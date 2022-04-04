From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: init at 3.1.10
Date: Mon, 04 Apr 2022 13:57:30 +0000
Message-ID: <167103.rc841769427@nixpkgs.nixlore.dev>
In-Reply-To: <167103.rc841753158@nixpkgs.nixlore.dev>
References: <167103@nixpkgs.nixlore.dev> <167103.rc841753158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167103#discussion_r841769427
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsdump/default.nix b/pkgs/tools/filesystems/xfsdump/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "XFS filesystem incremental dump utility";
> +    homepage = "https://www.gnu.org/software/hello/manual/";
> +    changelog = "http://xfs.org";
> +    license = licenses.gpl2Only;
> +    maintainers = [ maintainers.lunik1 ];
> +    platforms = platforms.all;

you're right, should be linux only
