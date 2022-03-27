From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop-appimage: refactor - added desktop entry
Date: Sun, 27 Mar 2022 14:11:10 +0000
Message-ID: <165848.rc835913522@nixpkgs.nixlore.dev>
In-Reply-To: <165848.patch.fc5e712dcc2a@nixpkgs.nixlore.dev>
References: <165848@nixpkgs.nixlore.dev> <165848.patch.fc5e712dcc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165848#discussion_r835913522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix
> @@ -1,16 +1,42 @@
> [...]
> +  pname = "session-desktop-appimage";
> +  src = fetchFromGitHub {
> +    owner = "oxen-io";
> +    repo = "session-desktop";
> +    rev = "v${version}";
> +    sha256 = "mlTwlGDJHG5shyDvcCsdlj+RVIX/HXlN/aLowtHPHQw=";
> +  };
> +  icon = "${src}/images/session/session_icon.png";

```suggestion
```
