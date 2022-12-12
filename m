From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshnamed: init at 0.2.0
Date: Mon, 12 Dec 2022 18:28:25 +0000
Message-ID: <205657.c1347023681@nixpkgs.nixlore.dev>
In-Reply-To: <205657@nixpkgs.nixlore.dev>
References: <205657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205657#issuecomment-1347023681
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the darwin build is broken. Please set `broken = stdenv.isDarwin;` for now. I think it can be fixed by updating `sys/unix` version upstream.
