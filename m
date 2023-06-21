From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Wed, 21 Jun 2023 11:22:11 +0000
Message-ID: <174113.c1600656317@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-1600656317
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu  As as side note I believe that box86 needs to use 32-bit libraries (ARMv7) even when it runs on a 64-bit host (Aarch64). (As it enables running 32-bit x86 programs). That is, I think that one needs to add a 32-bit version of nixpkkgs on a 64-bit system and install the package from there.
