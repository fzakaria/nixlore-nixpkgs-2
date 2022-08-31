From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: use installed package files as default for `--web`
Date: Wed, 31 Aug 2022 05:46:15 +0000
Message-ID: <188897.r1091320763@nixpkgs.nixlore.dev>
In-Reply-To: <188897@nixpkgs.nixlore.dev>
References: <188897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188897#pullrequestreview-1091320763
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested functional w/ nixpkgs-review

```
nix-shell -p nixpkgs-review python310Packages.websockify --run "nixpkgs-review pr 188897"
novnc --vnc localhost:5901
```

Reviewed-by: NeverBehave <NeverBehave@users.noreply.github.com>
