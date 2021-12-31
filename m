From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: Remove backslashes in ExecStart script
Date: Fri, 31 Dec 2021 14:24:25 +0000
Message-ID: <152692.c1003388839@nixpkgs.nixlore.dev>
In-Reply-To: <152692@nixpkgs.nixlore.dev>
References: <152692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152692#issuecomment-1003388839
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the other reason I asked. I run `prometheus-node-exporter` on dozens of nixos hosts just fine…
They all run 21.11 or 21.05 though. `ExecStart` looks like this:
```
ExecStart=/nix/store/qzgylz1sxn5v40km4z5msn889n8a6cry-node_exporter-1.2.2/bin/node_exporter \
   \
   \
  --web.listen-address 0.0.0.0:9100
```
Most of my host are porbably `systemd 249 (249.7)`.
