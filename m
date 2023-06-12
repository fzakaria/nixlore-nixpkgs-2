From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add grafanaPlugins.grafana-clickhouse-datasource
Date: Mon, 12 Jun 2023 22:35:22 +0000
Message-ID: <234347.c1588199027@nixpkgs.nixlore.dev>
In-Reply-To: <234347@nixpkgs.nixlore.dev>
References: <234347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234347#issuecomment-1588199027
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing these new changes locally I caught seemingly one typo, and also couldn't quite get the `attributeSet.key or throw "..."` to quite work. https://github.com/majiru/nixpkgs/commit/cfada95c5b0fb80d45e412d2940d27a1af39f38a is what I changed to get it building locally again. Didn't want to push over your code, so I pushed it to another branch.
