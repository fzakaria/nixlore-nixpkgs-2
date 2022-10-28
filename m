From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_obs-studio-plugins.obs-hyperion:_fix_Function_c?= =?utf-8?q?alled_without_required=E2=80=A6?=
Date: Fri, 28 Oct 2022 11:31:31 +0000
Message-ID: <198198.rc1007963647@nixpkgs.nixlore.dev>
In-Reply-To: <198198.patch.a34fb665ea4d@nixpkgs.nixlore.dev>
References: <198198@nixpkgs.nixlore.dev> <198198.patch.a34fb665ea4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198198#discussion_r1007963647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
> @@ -1,20 +1,26 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  cmakeFlags = [
> +    "-DOBS_SOURCE=${obs-studio.src}"
> +  ];
> +
>    meta = with lib; {
>      description = "OBS Studio plugin to connect to a Hyperion.ng server";

```suggestion
    description = "OBS Studio plugin to connect to a Hyperion.ng server";
    homepage = "https://github.com/hyperion-project/hyperion-obs-plugin";
```
