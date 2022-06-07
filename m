From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: refactor derivation and Darwin support
Date: Tue, 07 Jun 2022 13:09:36 +0000
Message-ID: <175851.rc891204346@nixpkgs.nixlore.dev>
In-Reply-To: <175851.patch.a97a4f491f59@nixpkgs.nixlore.dev>
References: <175851@nixpkgs.nixlore.dev> <175851.patch.a97a4f491f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175851#discussion_r891204346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-dxvk-compat.patch b/pkgs/misc/dxvk/darwin-dxvk-compat.patch
> @@ -1,35 +1,48 @@
> [...]
> +@@ -1971,8 +1975,8 @@ namespace dxvk {
>         enabled.core.features.logicOp                               = supported.core.features.logicOp;
>         enabled.core.features.shaderImageGatherExtended             = VK_TRUE;
>         enabled.core.features.variableMultisampleRate               = supported.core.features.variableMultisampleRate;
>  -      enabled.extTransformFeedback.transformFeedback              = VK_TRUE;
>  -      enabled.extTransformFeedback.geometryStreams                = VK_TRUE;
> -+        enabled.extTransformFeedback.transformFeedback              = supported.extTransformFeedback.transformFeedback;
> -+        enabled.extTransformFeedback.geometryStreams                = supported.extTransformFeedback.geometryStreams;

The diff view of github is very confusing here...
