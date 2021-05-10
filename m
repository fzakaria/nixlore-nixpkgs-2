From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycflow2dot: init at 0.2.3
Date: Mon, 10 May 2021 23:46:20 +0000
Message-ID: <122307.rc629752127@nixpkgs.nixlore.dev>
In-Reply-To: <122307.rc629730313@nixpkgs.nixlore.dev>
References: <122307@nixpkgs.nixlore.dev> <122307.rc629730313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122307#discussion_r629752127
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7794,6 +7794,8 @@ in
>  
>    pycangjie = pythonPackages.pycangjie;
>  
> +  pycflow2dot = python.pkgs.pycflow2dot;

this application works with python 2 and 3
and the manual prescribes the use of `pythonPackages` in such a statement
why is explicitly setting a python version preferred here?

also, does this mean the line immediately above this one is wrong, and the one 5 below?
(they're the ones i took my queue from)

(side question while i'm being nitpicky, is `pythonPackages` preferred over `python.pkgs`? which is shorter and doesn't require the shift key
and as i understand chapter 15.20.1.1.1 of the manual, the longer one is just an alias to the shorter)
