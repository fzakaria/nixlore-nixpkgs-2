From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wfdb: init at 10.6.2
Date: Tue, 07 Jun 2022 02:32:25 +0000
Message-ID: <176334.rc890712560@nixpkgs.nixlore.dev>
In-Reply-To: <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
References: <176334@nixpkgs.nixlore.dev> <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176334#discussion_r890712560
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      or Fortran, running under any operating system for which an ANSI/ISO or
> +      K&R C compiler is available, including all versions of Unix, MS-DOS,
> +      MS-Windows, the Macintosh OS, and VMS.
> +    '';
> +    homepage = "https://physionet.org/content/wfdb";
> +    # Library as LGPL2 and application as GPLv2 or later
> +    license = [ licenses.lgpl2 licenses.gpl2Plus ];
> +    maintainers = [ ];

Are you not interested to maintain it?
