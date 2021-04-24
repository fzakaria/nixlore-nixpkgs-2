From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kresd: allow package to be configured
Date: Sat, 24 Apr 2021 19:19:37 +0000
Message-ID: <120493.c826141034@nixpkgs.nixlore.dev>
In-Reply-To: <120493@nixpkgs.nixlore.dev>
References: <120493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120493#issuecomment-826141034
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any specific reason against using `nixpkgs.overlays`? IIRC we only add a `package` option if there's a good reason (for instance, you don't want to override `systemd` with an overlay unless necessary as this would rebuild a lot of stuff).
