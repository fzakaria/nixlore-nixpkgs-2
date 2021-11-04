From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Thu, 04 Nov 2021 17:00:01 +0000
Message-ID: <141477.c961236979@nixpkgs.nixlore.dev>
In-Reply-To: <141477@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#issuecomment-961236979
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> @eyJhb I'm [trying to upgrade](https://github.com/eyJhb/nixpkgs/compare/prometheus-2.3.3...basvandijk:prometheus-2.31.0) to the latest prometheus-2.31.0 and I noticed they moved the [web/ui](https://github.com/prometheus/prometheus/tree/v2.31.0/web/ui) package to npm workspaces. Any idea how to update your `pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh` to this new way?

It just seems to be sugar on top of npm, and nothing more. Currently it just builds the two components independently, and then fixes the paths. 

Should that be any issue? The webui works fine when I tested it :) - Are you available on Matrix for discussing any miscommunication? :)
