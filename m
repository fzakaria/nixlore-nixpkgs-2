From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Tue, 04 Aug 2020 23:02:37 +0000
Message-ID: <92106.c668868102@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-668868102
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU, the ofBorg check currently failing is on the file `nixos/doc/manual/release-notes/rl-2009.xml` modified by this PR, but it is not this PR which is introducing the problem (a trailing whitespace). I prefer not to interfere and causing potential merge conflicts.
