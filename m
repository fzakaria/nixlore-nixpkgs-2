From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: systemd unit hardening
Date: Fri, 20 Aug 2021 09:57:09 +0000
Message-ID: <134174.c902579491@nixpkgs.nixlore.dev>
In-Reply-To: <134174@nixpkgs.nixlore.dev>
References: <134174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134174#issuecomment-902579491
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are these upstream defaults or did you write this on your own?

Upstream does not use any of these hardening options: https://github.com/grafana/grafana/blob/v8.1.2/packaging/rpm/systemd/grafana-server.service
I used `systemd-analyse security` tool to manually select what should be set in the unit.

I just realize that I could also submit these changes to upstream: https://github.com/grafana/grafana/pull/38109
