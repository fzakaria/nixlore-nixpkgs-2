From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.dracula: 1.0 -> 1.0.1
Date: Tue, 06 Jul 2021 15:13:07 +0000
Message-ID: <128833.rc664647986@nixpkgs.nixlore.dev>
In-Reply-To: <128833.patch.385b1ac7f8a4@nixpkgs.nixlore.dev>
References: <128833@nixpkgs.nixlore.dev> <128833.patch.385b1ac7f8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128833#discussion_r664647986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -127,12 +127,12 @@ in rec {
> [...]
> -    version = "1.0";
> +    version = "1.0.1";
>      src = fetchFromGitHub {
>        owner = "dracula";
>        repo = "tmux";
>        rev = "v${version}";
> -      sha256 = "YINyER/HT3L7RpTclD3UNiCRj1CL4GPCBBEUJRqUyEQ=";
> +      sha256 = "sha256-+sKA/EkiKia/31SY1zYPz/bxLuwm6sSrGlip1DULw=";

```suggestion
      sha256 = "sha256-hq+sKA/EkiKia/31SY1zYPz/bxLuwm6sSrGlip1DULw=";
```
