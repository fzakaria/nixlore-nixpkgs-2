From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Fri, 19 May 2023 16:55:13 +0000
Message-ID: <229173.rc1199177953@nixpkgs.nixlore.dev>
In-Reply-To: <229173.patch.9e844c164ca7@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev> <229173.patch.9e844c164ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#discussion_r1199177953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -9,7 +9,7 @@
>  , speechd
>  , wayland
>  , branch
> -, common-updater-scripts, withOpenASAR ? false, withTTS ? false }:
> +, common-updater-scripts, withOpenASAR ? false, withVencord ? false, withTTS ? false }:

```suggestion
, common-updater-scripts
, withOpenASAR ? false
, withVencord ? false, vencord
, withTTS ? false
}:
```
