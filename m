From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Thu, 01 Sep 2022 16:55:52 +0000
Message-ID: <188354.rc960896440@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc957656189@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc957656189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r960896440
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,34 @@
>        dir + "/${name}"
>    ) (builtins.readDir dir));
>  
> +  # findBySuffix: String -> Path -> [ Path ]
> +  #
> +  # Given a suffix and directory, return a filtered list containing the full
> +  # path to all files matching the given suffix recursively.
> +  #

Is there a section in the manual talking about IFD? If there's not, there should be. I think that would be a good place to put such things.
