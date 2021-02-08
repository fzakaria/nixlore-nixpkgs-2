From: "Rovanion" <Rovanion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Mon, 08 Feb 2021 13:59:56 +0000
Message-ID: <112010.c775169966@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#issuecomment-775169966
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding:

```
checkInputs = [ slurm-full ];
```

or variations thereof in the package definition but to no avail. The thing I've been fighting with today is getting the test phase to output anything more informative than that it failed with an exit code 1. I'll return tomorrow and explore more.
