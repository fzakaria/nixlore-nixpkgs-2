From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.network_cmds: switch openssl to libressl
Date: Tue, 26 Apr 2022 19:20:14 +0000
Message-ID: <170454.c1110162283@nixpkgs.nixlore.dev>
In-Reply-To: <170454@nixpkgs.nixlore.dev>
References: <170454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170454#issuecomment-1110162283
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of those look related to SANE. I don’t know if the derivations are individually marked broken, but `sane-backends` doesn’t build currently on Darwin, so they wouldn’t build regardless. I’ve opened PR #169510 to fix that.
