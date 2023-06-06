From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add grafanaPlugins.grafana-clickhouse-datasource
Date: Tue, 06 Jun 2023 19:37:57 +0000
Message-ID: <234347.c1579340874@nixpkgs.nixlore.dev>
In-Reply-To: <234347@nixpkgs.nixlore.dev>
References: <234347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234347#issuecomment-1579340874
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I happen to need the same thing. Your approach is fine for downloading the appropriate zipfile, however I would always prefer building things from source. In this case maybe a compromise of downloading the x86_64-linux zipfile (regardless of our platform), then building the go binary from source and replacing it in the zipfile.
Let me know if you want to try this, or if you would like me to pick this up in a separate PR.
