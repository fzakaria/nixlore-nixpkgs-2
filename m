From: "ZenithalHourlyRate" <ZenithalHourlyRate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains{,-ng}: install default config
Date: Tue, 17 May 2022 16:59:36 +0000
Message-ID: <172896.r975817423@nixpkgs.nixlore.dev>
In-Reply-To: <172896@nixpkgs.nixlore.dev>
References: <172896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172896#pullrequestreview-975817423
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me on x86_64-linux
```
nix-build -A proxychains-ng
nix-build -A proxychains
```

Reviewed-by: ZenithalHourlyRate <ZenithalHourlyRate@users.noreply.github.com>
