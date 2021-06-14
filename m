From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Add reasonable memory_backing_dir default for qemu.
Date: Mon, 14 Jun 2021 08:17:04 +0000
Message-ID: <105123.c860486429@nixpkgs.nixlore.dev>
In-Reply-To: <105123@nixpkgs.nixlore.dev>
References: <105123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105123#issuecomment-860486429
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be wary of changing libvirt defaults since they have been chosen for a reason. Nevertheless the option looks like something most people want so I would move it to the example section of `qemuVerbatimConfig`.
