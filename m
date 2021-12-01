From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on google-compute-engine 20190124 => 20200113.0: all binaries are lost
Date: Wed, 01 Dec 2021 14:30:58 +0000
Message-ID: <148127.c983698315@nixpkgs.nixlore.dev>
In-Reply-To: <148127@nixpkgs.nixlore.dev>
References: <148127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148127#issuecomment-983698315
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpcloud I'm answering from my phone.
There shouldn't be any errors while deploying the VM, however, the GCE related services will all fail, because of the missing executables, like `google_clock_skew_daemon` at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/google-compute-config.nix#L126
