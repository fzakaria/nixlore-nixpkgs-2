From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libomxil-bellagio: Fix -Wstringop-truncation error
Date: Fri, 17 Mar 2023 09:42:38 +0000
Message-ID: <218627.c1473538542@nixpkgs.nixlore.dev>
In-Reply-To: <218627@nixpkgs.nixlore.dev>
References: <218627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218627#issuecomment-1473538542
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the test and reference. Seems it affects a few other non-x86 systems as well. I'll test a bit more and clarify the commit message.

Still I'm unconvinced that a code patch would be better than just un-`-Werror`ing the warning though.
