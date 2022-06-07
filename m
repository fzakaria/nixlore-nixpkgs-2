From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] opensnitch-ui: fix events table and notifications
Date: Tue, 07 Jun 2022 15:15:03 +0000
Message-ID: <176472.c1148811180@nixpkgs.nixlore.dev>
In-Reply-To: <176472@nixpkgs.nixlore.dev>
References: <176472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176472#issuecomment-1148811180
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof I'm running stable and tested with:
```
nix-env -e opensnitch-ui
git branch local/backport-175954-to-release-22.05 upstream/backport-175954-to-release-22.05
git checkout local/backport-175954-to-release-22.05
nix-env -f . -iA opensnitch-ui
opensnitch-ui
```

Works as intended.
