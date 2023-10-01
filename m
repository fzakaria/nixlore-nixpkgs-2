From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 14:59:16 +0000
Message-ID: <255688.rc1342148092@nixpkgs.nixlore.dev>
In-Reply-To: <255688.rc1342144973@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.rc1342144973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342148092
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  makeWrapper,

ohh, didn't see you here you were hidden. It does do *things* on my machine, not sure it that's enough to verify it's actually working :woman_shrugging: 

```
nix run ./#yunfaavatar
[INFO] Loaded the config (/home/ces/.config/yunfaAvatar/config.conf)

[INFO] Downloading an avatar
[INFO] Avatar size is 41,889 bytes
[INFO] Converted avatar to base64

[INFO] Finished
```
