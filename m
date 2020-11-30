From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Mon, 30 Nov 2020 20:44:04 +0000
Message-ID: <105469.c736031794@nixpkgs.nixlore.dev>
In-Reply-To: <105469@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#issuecomment-736031794
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo I think I caught it! It hangs on the line: `systemd[1]: Startup finished in xxxxs (kernel) + yyyys (userspace) = zm z's.` I wonder what's happening inside of the VM?
