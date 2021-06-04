From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Fri, 04 Jun 2021 15:51:18 +0000
Message-ID: <125234.c854830508@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-854830508
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They way I see it, *everything* was historically a.out, and the only reason upstream didn't change was netbsd was fine making any patches locally. Furthermore, per conventions this should be `i686-unknown-netbsd-elf`if some sort of distinguisher is really necessarily.

I can't imagine very much uses a.out at this point, so I think it would be at least good to have the conversation, and put forth `.*-netbsd-elf` as a fallback if back compat is still an issue.
