From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.3 -> 250.4
Date: Wed, 23 Mar 2022 15:45:04 +0000
Message-ID: <165411.c1076501147@nixpkgs.nixlore.dev>
In-Reply-To: <165411@nixpkgs.nixlore.dev>
References: <165411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165411#issuecomment-1076501147
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really test this right now, as `elfutils` (dependency of systemd) doesn't build in staging (and staging-next): https://github.com/NixOS/nixpkgs/pull/160259#issuecomment-1076434566
