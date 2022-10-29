From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Sat, 29 Oct 2022 10:27:05 +0000
Message-ID: <198113.c1295795543@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1295795543
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please explain your reasoning behind this PR?

It looks like the values we set are actually Grafana's defaults (you can check `<grafana-store-path>/share/grafana/conf/defaults.ini` to confirm it). So even when the PR is merged, the values will be the same in the resulting config, so that doesn't really give us any security advantage or otherwise, and I think there's an argument to be made that setting the defaults explicitly is better because the defaults become more visible.

Am I wrong?
