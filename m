From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tanidvr: init at 1.4.1
Date: Tue, 13 Jun 2023 19:09:03 +0000
Message-ID: <221087.rc1228584895@nixpkgs.nixlore.dev>
In-Reply-To: <221087.patch.da83e7667ee5@nixpkgs.nixlore.dev>
References: <221087@nixpkgs.nixlore.dev> <221087.patch.da83e7667ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221087#discussion_r1228584895
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/tanidvr/default.nix b/pkgs/applications/video/tanidvr/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "TaniDVR is a CLI tool for managing and capturing video from Linux-based OEM surveillance DVRs which use DVR-IP protocol";
> +    homepage = "https://sourceforge.net/projects/tanidvr";
> +    license = lib.licenses.gpl3;
> +    maintainers = [ lib.maintainers.pho ];
> +    platforms = with lib.platforms; linux;

```suggestion
    platforms = lib.platforms.linux;
```
