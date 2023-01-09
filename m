From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lima-bin: init binary derivation at 0.14.2
Date: Mon, 09 Jan 2023 15:25:39 +0000
Message-ID: <209171.c1375792333@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171#issuecomment-1375792333
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tricktron your VM is running qemu

> INFO[0000] [hostagent] Starting QEMU (hint: to watch the boot progress, see "/Users/tricktron/.lima/colima/serial.log")

That works on my end too. But I'm trying to get a `VZ` VM to run, which requires the entitlement. You have to set `vmType: vz` in the configuration YAML (`~/.lima/default/default.yaml`)
