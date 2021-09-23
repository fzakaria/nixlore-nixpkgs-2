From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting `dev.i915.perf_stream_paranoid` via `boot.kernel.sysctl` doesn't persist reboots
Date: Thu, 23 Sep 2021 18:03:35 +0000
Message-ID: <139182.c926036859@nixpkgs.nixlore.dev>
In-Reply-To: <139182@nixpkgs.nixlore.dev>
References: <139182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139182#issuecomment-926036859
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this is a issue on other distros too
https://forum.manjaro.org/t/cant-change-dev-i915-perf-stream-paranoid-to-0/66339

the command run by the systemd service can be run manually by doing
```$(nix-build '<nixos>' -A systemd)/lib/systemd/systemd-sysctl```
