From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.8.1 -> 5.8.7
Date: Sun, 06 Sep 2020 11:28:08 +0000
Message-ID: <97038.c687763049@nixpkgs.nixlore.dev>
In-Reply-To: <97038@nixpkgs.nixlore.dev>
References: <97038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97038#issuecomment-687763049
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get anything decent working ad-hoc but I think most of these were broken before too.

https://github.com/Mic92/nixpkgs-review/issues/85 should cover this use-case though.

> Well, you often do not know in advance if the next release will contain breaking API changes for free but out-of-tree modules.

I meant a blocklist that gets amended when a new ABI becomes incompatible. E.g. no longer works on 5.8 -> mark as broken for >=5.8.

Though it seems like many of the packages were already marked as broken. Not sure why nixpkgs-review tried to build them and reported them as failures when they were known to be bad before and after.  
cc @Mic92
