From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Wed, 23 Mar 2022 08:53:46 +0000
Message-ID: <160259.c1076107155@nixpkgs.nixlore.dev>
In-Reply-To: <160259@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#issuecomment-1076107155
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more interesting thing would be to switch the default strip flag, i.e. even packages not using `separateDebugInfo`, but right now I didn't feel confident enough to do that.  (and there we might really have to do it based on the system, for portability)
