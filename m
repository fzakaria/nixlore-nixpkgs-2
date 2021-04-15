From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.statHook: init
Date: Thu, 15 Apr 2021 09:36:06 +0000
Message-ID: <119507.c820282065@nixpkgs.nixlore.dev>
In-Reply-To: <119507@nixpkgs.nixlore.dev>
References: <119507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119507#issuecomment-820282065
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MatthewCroughan ***@***.***> writes:

> How come the closure relies on systemd-minimal?

fetchcvs -> openssh -> libfido2 -> systemd-minimal

What you're looking at is the build closure, not the runtime one, fwiw.
