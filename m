From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Sun, 28 May 2023 21:14:30 +0000
Message-ID: <234506.rc1208656901@nixpkgs.nixlore.dev>
In-Reply-To: <234506.rc1208635570@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.rc1208635570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1208656901
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    meta = with lib; {
> +        description = "Filebrowser is a web application for managing files and directories";
> +        homepage = "https://filebrowser.org";
> +        license = licenses.asl20;
> +        maintainers = with maintainers; [ nielsegberts ];
> +        platforms = platforms.unix;
> +  };

Removed
