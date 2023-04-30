From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix assertions leaking into YAML
Date: Sun, 30 Apr 2023 09:18:19 +0000
Message-ID: <224891.c1528978532@nixpkgs.nixlore.dev>
In-Reply-To: <224891@nixpkgs.nixlore.dev>
References: <224891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224891#issuecomment-1528978532
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now that I think of it: it was silently removed already because of the `flip removeAttrs` part in the `apply` of `datasources`, so this will have zero impact.
