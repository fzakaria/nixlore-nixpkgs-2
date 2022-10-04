From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Tue, 04 Oct 2022 20:03:27 +0000
Message-ID: <193929.c1267516167@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929#issuecomment-1267516167
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro Thanks for pointing out the problem.

I'm not sure if this is specific enough to the NixOS installation process to include here. `mkfs.fat` leaving traces of previous ZFS formatting does not seem something we should be responsible for. 

Before going into wording and clarifications, we should clarify if there is a better way to guide users around such problems other than - in the extreme - maintaining our own knowledge-base (which I don't think we can afford as a community). I'd rather include a link to such a knowledge-base on e.g. the pitfalls of formatting partitions.

What do NixOS maintainers think about this?
