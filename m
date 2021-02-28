From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: 3.22.1 -> 3.23.0
Date: Sun, 28 Feb 2021 17:33:34 +0000
Message-ID: <114641.r600282479@nixpkgs.nixlore.dev>
In-Reply-To: <114641@nixpkgs.nixlore.dev>
References: <114641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114641#pullrequestreview-600282479
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114641#issuecomment-787488385)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114641]$ ./results/doppler/bin/doppler -v
v3.23.0
...
ew/pr-114641]$ ./results/doppler/bin/doppler changelog
CLI v3.23.0
· Add support for Apple silicon, aka ARM-based Macs

CLI v3.22.1
· Display error when specified configuration dir doesn't exist
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
