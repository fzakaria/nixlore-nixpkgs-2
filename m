From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cre2: 0.3.0 -> 0.3.6
Date: Wed, 18 Nov 2020 22:49:47 +0000
Message-ID: <104127.rc526475756@nixpkgs.nixlore.dev>
In-Reply-To: <104127.patch.fd38f3aa6b2e@nixpkgs.nixlore.dev>
References: <104127@nixpkgs.nixlore.dev> <104127.patch.fd38f3aa6b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104127#discussion_r526475756
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cre2/default.nix b/pkgs/development/libraries/cre2/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "marcomaggi";
>      repo = "cre2";
> -    rev = "v${version}";
> +    rev = "${version}";

```suggestion
    rev = version;
```
