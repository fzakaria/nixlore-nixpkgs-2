From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sorted-grep: init at 1.0
Date: Fri, 21 Oct 2022 01:15:51 +0000
Message-ID: <196866.rc1001262826@nixpkgs.nixlore.dev>
In-Reply-To: <196866.rc1000185669@nixpkgs.nixlore.dev>
References: <196866@nixpkgs.nixlore.dev> <196866.rc1000185669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196866#discussion_r1001262826
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sorted-grep/default.nix b/pkgs/tools/text/sorted-grep/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Sgrep (sorted grep) searches sorted input files for lines that match a search key";
> +    longDescription = ''
> +      Sgrep (sorted grep) searches sorted input files for lines that match a search
> +      key and outputs the matching lines. When searching large files sgrep is much
> +      faster than traditional Unix grep, but with significant restrictions.
> +    '';
> +    platforms = platforms.unix;
> +    license = licenses.gpl3;

Then it should be `gpl3Plus`.
