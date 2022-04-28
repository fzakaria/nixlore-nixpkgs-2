From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remnote: init at 1.7.6
Date: Thu, 28 Apr 2022 11:09:20 +0000
Message-ID: <170711.rc860762312@nixpkgs.nixlore.dev>
In-Reply-To: <170711.patch.d6881554a47b@nixpkgs.nixlore.dev>
References: <170711@nixpkgs.nixlore.dev> <170711.patch.d6881554a47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170711#discussion_r860762312
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    url = "https://download.remnote.io/RemNote-${version}.AppImage";
> +    sha256 = "sha256-yRUpLev/Fr3mOamkFgevArv2UoXgV4e6zlyv7FaQ4RM=";
> +  };
> +
> +  meta = with lib; {
> +    description = "A note-taking application focused on learning and productivity";
> +    homepage = "https://remnote.com/";
> +    license = licenses.unfree;

```suggestion
    license = licenses.unfree;
    platforms = platforms.linux;
```
Appimage only runs on linux. Also missing maintainer
