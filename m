From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.19 binaries that use `@resources` SystemCallFilter crashing on startup due to SECCOMP failure
Date: Sun, 23 Oct 2022 22:27:51 +0000
Message-ID: <197443.c1288215910@nixpkgs.nixlore.dev>
In-Reply-To: <197443@nixpkgs.nixlore.dev>
References: <197443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197443#issuecomment-1288215910
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/197379 looks like it could a fix for this? (Update: Confirmed this fixes it.)

Also, we should look into:
* why the test passes, despite dnscrypt-proxy2 failing to start.
* what triggered this issue? I see no recent changes to dnscrypt-proxy2 pkg or service.
