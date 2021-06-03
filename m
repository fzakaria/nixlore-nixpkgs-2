From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: root coredumps warn "Cannot resolve systemd-coredump user"
Date: Thu, 03 Jun 2021 22:14:10 +0000
Message-ID: <120803.c854220409@nixpkgs.nixlore.dev>
In-Reply-To: <120803@nixpkgs.nixlore.dev>
References: <120803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120803#issuecomment-854220409
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still happening regularly due to a bug in openssh (race conditions in process shutdown can cause seccomp filters to trigger)
