From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: disable systemd-gpt-auto-generator by default
Date: Thu, 18 Nov 2021 17:50:41 +0000
Message-ID: <146497.c973113137@nixpkgs.nixlore.dev>
In-Reply-To: <146497@nixpkgs.nixlore.dev>
References: <146497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146497#issuecomment-973113137
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it can be reenabled with (i put it in the example value)
```
systemd.generators = { systemd-gpt-auto-generator = "${config.systemd.package}/lib/systemd/system-generators/systemd-gpt-auto-generator"; };
```

lets wait at least until branchoff before merging
