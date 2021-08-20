From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: systemd unit hardening
Date: Fri, 20 Aug 2021 11:31:17 +0000
Message-ID: <134174.c902628444@nixpkgs.nixlore.dev>
In-Reply-To: <134174@nixpkgs.nixlore.dev>
References: <134174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134174#issuecomment-902628444
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a `grafana` user so pardon my ignorant question: does `grafana` ever send e-mail?

Hmm, maybe with the alterting module it might. In that case, do you think `RestrictSUIDSGID = true;` is going to break email sending?
