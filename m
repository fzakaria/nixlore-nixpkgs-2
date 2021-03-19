From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt2tc: init at 2020-12-30
Date: Fri, 19 Mar 2021 21:51:19 +0000
Message-ID: <116287.rc597992916@nixpkgs.nixlore.dev>
In-Reply-To: <116287.patch.fab960816311@nixpkgs.nixlore.dev>
References: <116287@nixpkgs.nixlore.dev> <116287.patch.fab960816311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116287#discussion_r597992916
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gpt2tc/0001-add-python-shebang.patch b/pkgs/tools/text/gpt2tc/0001-add-python-shebang.patch
> @@ -0,0 +1,10 @@
> +diff --git a/gpt2convert.py b/gpt2convert.py
> +index 34ca909..6e6cac5 100644
> +--- a/gpt2convert.py
> ++++ b/gpt2convert.py
> +@@ -1,3 +1,5 @@
> ++#!/usr/bin/env python3
> ++

this should probably be upstreamed as well.
