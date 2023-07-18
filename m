From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realvnc-vnc-viewer: support darwin
Date: Tue, 18 Jul 2023 01:57:18 +0000
Message-ID: <242078.rc1266092878@nixpkgs.nixlore.dev>
In-Reply-To: <242078.rc1257745296@nixpkgs.nixlore.dev>
References: <242078@nixpkgs.nixlore.dev> <242078.rc1257745296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242078#discussion_r1266092878
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/realvnc-vnc-viewer/default.nix b/pkgs/tools/admin/realvnc-vnc-viewer/default.nix
> @@ -1,56 +1,23 @@
> [...]
> -    mainProgram = "vncviewer";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = {
>        fullName = "VNC Connect End User License Agreement";
>        url = "https://static.realvnc.com/media/documents/LICENSE-4.0a_en.pdf";
>        free = false;
>      };
>      maintainers = with maintainers; [ emilytrau onedragon ];

sorry about that
