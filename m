From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-rpc: add patch for typing_extensions 4.0.2.0
Date: Fri, 28 Jan 2022 12:03:04 +0000
Message-ID: <157127.rc794446015@nixpkgs.nixlore.dev>
In-Reply-To: <157127.rc794424527@nixpkgs.nixlore.dev>
References: <157127@nixpkgs.nixlore.dev> <157127.rc794424527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157127#discussion_r794446015
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transmission-rpc/typing-extensions.patch b/pkgs/development/python-modules/transmission-rpc/typing-extensions.patch
> @@ -0,0 +1,103 @@
> [...]
> +@@ -745,11 +745,11 @@ python-versions = "*"
> + 
> + [[package]]
> + name = "typing-extensions"
> +-version = "3.10.0.2"
> +-description = "Backported and Experimental Type Hints for Python 3.5+"
> ++version = "4.0.1"
> ++description = "Backported and Experimental Type Hints for Python 3.6+"

Great, then let's drop the patch.
