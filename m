From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.edit: init at 1.0.2
Date: Tue, 21 Sep 2021 18:03:49 +0000
Message-ID: <135786.rc713291432@nixpkgs.nixlore.dev>
In-Reply-To: <135786.patch.950485ee1a2c@nixpkgs.nixlore.dev>
References: <135786@nixpkgs.nixlore.dev> <135786.patch.950485ee1a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135786#discussion_r713291432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix b/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "edit-weechat";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "keith";
> +    repo = "edit-weechat";
> +    rev = "1.0.2";

```suggestion
stdenv.mkDerivation rec {
  pname = "edit-weechat";
  version = "1.0.2";

  src = fetchFromGitHub {
    owner = "keith";
    repo = "edit-weechat";
    rev = version;
```
