From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drat-trim: 2020-06-05 -> 2023-05-22
Date: Tue, 12 Sep 2023 08:22:55 +0000
Message-ID: <254490.rc1322639568@nixpkgs.nixlore.dev>
In-Reply-To: <254490.patch.8c55974f8920@nixpkgs.nixlore.dev>
References: <254490@nixpkgs.nixlore.dev> <254490.patch.8c55974f8920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254490#discussion_r1322639568
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/drat-trim/default.nix b/pkgs/applications/science/logic/drat-trim/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "marijnheule";
>      repo = "drat-trim";
> -    rev = "9afad0f7156a1e9c6ce19dce5d72cf1cb9a3ef27";
> -    sha256 = "1zq585igfaknwqbvv2cji744016zxadbvr0ifr5l6yq13m0vvn3b";
> +    rev = "2e5e29cb0019d5cfd547d4208dca1b3ec290349f";
> +    sha256 = "sha256-sV3A0f1TLSaTIdAtT6y8rU3ZS2UqEePJYSf3UySOlSA=";

```suggestion
    hash = "sha256-sV3A0f1TLSaTIdAtT6y8rU3ZS2UqEePJYSf3UySOlSA=";
```
