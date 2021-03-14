From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: 3.8 -> 3.9
Date: Sun, 14 Mar 2021 11:44:30 +0000
Message-ID: <116304.rc593887005@nixpkgs.nixlore.dev>
In-Reply-To: <116304.patch.cb515ac86c3d@nixpkgs.nixlore.dev>
References: <116304@nixpkgs.nixlore.dev> <116304.patch.cb515ac86c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116304#discussion_r593887005
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -760,7 +760,7 @@ and in this case the `python38` interpreter is automatically used.
>  
>  ### Interpreters
>  
> -Versions 2.7, 3.6, 3.7, 3.8 and 3.9 of the CPython interpreter are available as
> +Versions 2.7, 3.6, 3.7, 3.8 and 3.8 of the CPython interpreter are available as
>  respectively `python27`, `python36`, `python37`, `python38` and `python39`. The
>  aliases `python2` and `python3` correspond to respectively `python27` and
>  `python39`. The attribute `python` maps to `python2`. The PyPy interpreters

This seems to have been wrong before this change.
