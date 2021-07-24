From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-cli: init 20200106
Date: Sat, 24 Jul 2021 18:02:08 +0000
Message-ID: <131275.rc676027783@nixpkgs.nixlore.dev>
In-Reply-To: <131275.patch.88cb7c8f6329@nixpkgs.nixlore.dev>
References: <131275@nixpkgs.nixlore.dev> <131275.patch.88cb7c8f6329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131275#discussion_r676027783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "telegram-cli";
> +  version = "20200106";
> +
> +  src = fetchFromGitHub {
> +    owner = "kenorb-contrib";
> +    repo = "tg";
> +    rev = "e63c9ddcf391de7f131c5d0849713b2fe14fef11";

```suggestion
stdenv.mkDerivation rec {
  pname = "telegram-cli";
  version = "20200106";

  src = fetchFromGitHub {
    owner = "kenorb-contrib";
    repo = "tg";
    rev = version;
```
