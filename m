From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: systemd unit hardening
Date: Fri, 20 Aug 2021 12:17:46 +0000
Message-ID: <134174.c902651150@nixpkgs.nixlore.dev>
In-Reply-To: <134174@nixpkgs.nixlore.dev>
References: <134174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134174#issuecomment-902651150
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `grafana` cannot be configured to use `sendmail` then this wouldn't be an issue. Presumably `grafana` takes care of mail queuing itself, instead of relying on the system MTA. Doing a quick search I can't seem to find any way to configure `grafana` to use `sendmail`, so you can ignore my previous comment :smile:
