From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-rpc: add patch for typing_extensions 4.0.2.0
Date: Fri, 28 Jan 2022 11:30:57 +0000
Message-ID: <157127.rc794425751@nixpkgs.nixlore.dev>
In-Reply-To: <157127.rc794424527@nixpkgs.nixlore.dev>
References: <157127@nixpkgs.nixlore.dev> <157127.rc794424527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157127#discussion_r794425751
X-GitHub-Login: eyJhb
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

Raw output after invoking `poetry update typing_extensions`. Didn't want to mess anymore with it.
This is a temp fix, until they tag the version they have upstream with the correct version :)

EDIT: all this is because the version for transmission-rpc in master have bumped typing_extensions, but they have not yet released a version with it.
