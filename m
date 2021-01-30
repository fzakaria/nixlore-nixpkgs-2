From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Sat, 30 Jan 2021 01:40:19 +0000
Message-ID: <110405.r579714187@nixpkgs.nixlore.dev>
In-Reply-To: <110405@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#pullrequestreview-579714187
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 110405` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- abi-compliance-checker
- abi-dumper
- bareos
- ctypes_sh
- libsystemtap
- sysdig

Due to the number of rebuilds on linux, let's target staging with this. I'll build some dependees on linux and then we can keep an eye on it in staging-next.
