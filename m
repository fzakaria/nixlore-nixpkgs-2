From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 85.0.4183.121 -> 86.0.4240.75
Date: Fri, 09 Oct 2020 19:54:37 +0000
Message-ID: <99975.c706374313@nixpkgs.nixlore.dev>
In-Reply-To: <99975@nixpkgs.nixlore.dev>
References: <99975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99975#issuecomment-706374313
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so according to CI AArch64 should likely be fine.
I forgot to test Chrome but both M86 and M87 from the beta and dev channels where fine a few weeks ago.

M86 has (AFAIK unintentionally) enabled VA-API by default (**edit:** we might actually be fine due to `disable-accelerated-video-decode`) and I'll open another PR to disable it by default as before.

@TredwellGit thanks again for the ANGLE patch and for your testing :)
