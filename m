From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-03-16
Date: Fri, 24 Mar 2023 10:23:14 +0000
Message-ID: <221461.c1482572048@nixpkgs.nixlore.dev>
In-Reply-To: <221461@nixpkgs.nixlore.dev>
References: <221461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221461#issuecomment-1482572048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp: can you look at perl (test) regressions stemming from removal of weak password-hashing algorithms?  (you're in `lib.teams.perl.members`)  In particular I didn't immediately see what to do about https://hydra.nixos.org/build/213476142 (same for all platforms)
