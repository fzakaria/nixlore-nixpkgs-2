From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sat, 22 Jan 2022 19:43:39 +0000
Message-ID: <155134.rc790178185@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc790176639@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc790176639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790178185
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    description = "Allows you to mount your Dropbox folder as if it were a local filesystem or SMB share";
> +    homepage = "https://thelig.ht/code/dbxfs/";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.mausch ];
> +  };
> +}
> +

Fixed in ca1cbcfe0a03bfb35d78d41d55cf597b8e1cb068
