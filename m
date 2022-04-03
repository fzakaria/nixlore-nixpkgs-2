From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add a package for ble.sh
Date: Sun, 03 Apr 2022 09:33:42 +0000
Message-ID: <160857.rc841193984@nixpkgs.nixlore.dev>
In-Reply-To: <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
References: <160857@nixpkgs.nixlore.dev> <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160857#discussion_r841193984
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/blesh/default.nix b/pkgs/misc/blesh/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/akinomyoga/ble.sh";
> +    description = "A full-featured line editor written in pure Bash";
> +    longDescription = "A full-featured line editor written in pure Bash with Syntax highlighting, auto suggestions, vim modes, etc. in Bash interactive sessions!";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ aryak ];
> +    platforms = platforms.linux;

I would have thought that ble.sh would be portable?
