From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Tue, 12 Jan 2021 18:47:56 +0000
Message-ID: <109094.c758862055@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-758862055
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of idle curiosity, is there a reason more of the `modules_closure.sh` logic wasn't lifted into rust?

No reason in particular, I might do more actually.
I wanted to get something out there, to get some feedback first.

**edit**: I remember now. One piece of code that can not be easily ported to rust is `nuke-ref`..
