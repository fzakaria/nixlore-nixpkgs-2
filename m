From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: init at 3.1.10
Date: Mon, 04 Apr 2022 09:26:20 +0000
Message-ID: <167103.rc841537632@nixpkgs.nixlore.dev>
In-Reply-To: <167103.patch.2105726e8737@nixpkgs.nixlore.dev>
References: <167103@nixpkgs.nixlore.dev> <167103.patch.2105726e8737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167103#discussion_r841537632
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsdump/default.nix b/pkgs/tools/filesystems/xfsdump/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    patchShebangs ./install-sh
> +  '';
> +
> +  meta = with lib; {
> +    description = "XFS filesystem incremental dump utility";
> +    homepage = "https://www.gnu.org/software/hello/manual/";
> +    changelog = "http://xfs.org";
> +    license = licenses.gpl2;

People have been trying to transition away from this to stuff like `gpl2Plus` or `gpl2Only`, because `gpl2` is (legally) ambiguous.
