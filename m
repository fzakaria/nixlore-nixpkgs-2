From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix assertions leaking into YAML
Date: Fri, 07 Apr 2023 07:02:37 +0000
Message-ID: <224891.c1500004956@nixpkgs.nixlore.dev>
In-Reply-To: <224891@nixpkgs.nixlore.dev>
References: <224891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224891#issuecomment-1500004956
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it would be nicer to fix this rather than silently removing it. Especially considering that nobody seems to have gotten a warning.
