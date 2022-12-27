From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana started to listen globally by default instead of only on localhost (22.05 -> 22.11)
Date: Tue, 27 Dec 2022 03:37:59 +0000
Message-ID: <207769.c1365585520@nixpkgs.nixlore.dev>
In-Reply-To: <207769@nixpkgs.nixlore.dev>
References: <207769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207769#issuecomment-1365585520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without enabled (and properly configured) firewall this could result in situations where people are exposing their Grafana installation unintentionally.

but the default settings should suffice to catch this, right?


This also matches the upstream grafana default https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#http_addr
