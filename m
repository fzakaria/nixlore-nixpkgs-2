From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: init at 3.1.10
Date: Mon, 04 Apr 2022 13:43:20 +0000
Message-ID: <167103.rc841753095@nixpkgs.nixlore.dev>
In-Reply-To: <167103.patch.2105726e8737@nixpkgs.nixlore.dev>
References: <167103@nixpkgs.nixlore.dev> <167103.patch.2105726e8737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167103#discussion_r841753095
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsdump/default.nix b/pkgs/tools/filesystems/xfsdump/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    make configure
> +    patchShebangs ./install-sh
> +  '';
> +
> +  meta = with lib; {
> +    description = "XFS filesystem incremental dump utility";
> +    homepage = "https://www.gnu.org/software/hello/manual/";

this seems wrong
