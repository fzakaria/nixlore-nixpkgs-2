From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Wed, 02 Jun 2021 10:17:33 +0000
Message-ID: <125234.c852905378@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-852905378
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i686-unknown-netbsdelf works. @sternenseemann I'm guessing your problem is that you're specifying the triple, so we won't generate one? I tested with crossSystem.system = i686-netbsd.

Okay, will try again, I thought it would parse `i686-unknown-netbsd` and spit it out as `i686-unknown-netbsdelf` again.
