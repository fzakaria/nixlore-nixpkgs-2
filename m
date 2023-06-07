From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add grafanaPlugins.grafana-clickhouse-datasource
Date: Wed, 07 Jun 2023 19:46:29 +0000
Message-ID: <234347.c1581411626@nixpkgs.nixlore.dev>
In-Reply-To: <234347@nixpkgs.nixlore.dev>
References: <234347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234347#issuecomment-1581411626
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think building from source, where it makes sense for the specific plugin, here would be great. I am not sure exactly what would be the easiest way to do that would be, does it make sense to start treating the plugins as more full fledged packages instead of having these inherited defaults?

I also think your solution of making `zipHash` an attributeset is quite nice, I will try and refactor this to use that approach.
