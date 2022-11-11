From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-22.05] systemd: 250.4 -> 250.7
Date: Fri, 11 Nov 2022 19:26:59 +0000
Message-ID: <200383.c1312098809@nixpkgs.nixlore.dev>
In-Reply-To: <200383@nixpkgs.nixlore.dev>
References: <200383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200383#issuecomment-1312098809
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building this, but the `openldap` build/test was broken. I rebased it on the current `staging-{,next]}22.05` branches, and the build succeeded there.

I successfully ran `nixosTests.systemd`. Let's get this in.
