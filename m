From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Fri, 19 May 2023 13:38:17 +0000
Message-ID: <232631.rc1198969492@nixpkgs.nixlore.dev>
In-Reply-To: <232631.patch.97c45e2f5b2f@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.patch.97c45e2f5b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1198969492
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  inherit pname appname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "pbek";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-k9hOGI/TmiftwhSHQEh3ZVV8kkMSs1yKejqHelFSQJ4=";

```suggestion
    hash = "sha256-k9hOGI/TmiftwhSHQEh3ZVV8kkMSs1yKejqHelFSQJ4=";
```
