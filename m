From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ukify (to cross compile)
Date: Thu, 20 Jul 2023 21:25:59 +0000
Message-ID: <244531.c1644628933@nixpkgs.nixlore.dev>
In-Reply-To: <244531@nixpkgs.nixlore.dev>
References: <244531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244531#issuecomment-1644628933
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cannot execute binary file: Exec format error

Ahh I think I bamboozled myself by having binfmt enabled. Thank you for untangeling the mess @Artturin! I still have to wrap my head around why we need targetPackages though.

I'll incorporate your suggestions tomorrow.
