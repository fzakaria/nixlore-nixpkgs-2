From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/uwsgi: fix compiling and linking the php plugin in uwsgi
Date: Sun, 27 Dec 2020 14:14:21 +0000
Message-ID: <107403.c751472588@nixpkgs.nixlore.dev>
In-Reply-To: <107403@nixpkgs.nixlore.dev>
References: <107403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107403#issuecomment-751472588
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


    > The backport process to stable branches (20.09 now) is manual and
    > the policy is to only backport security or bug fixes.  This PR is
    > technically fixing PHP supports, but it's really adding a new
    > feature and does non-trivial changes to uwsgi: I don't think it's
    > a good idea to backport it.

A new feature? It just fixes something that worked like a charm in 20.03 and
is broken in 20.09, it doesn't add any new functionality. It isn't a
new, incompatible, release of uwsgi. If you don't need the PHP module
nothing will change for you.

    > If you need it, you could pick the uwsgi package from the unstable
    > channel while staying on 20.09. I can't find a guide or example right
    > know, if you're interested I can explain it to you.

There's no need, thanks. I just wanted me to save the hassle of using PHP
and other plugins from unstable.

-- 
Alberto Berti  -  Information Technology Consultant
PGP: 9377 A68C C5B5 B534 36BD  F20B E3B5 C559 99D6 7CF9

            "gutta cavat lapidem"
