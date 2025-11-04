From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.dockerTools: missing /tmp
Date: Tue, 04 Nov 2025 16:29:44 +0000
Message-ID: <257172.c3486900389@nixpkgs.nixlore.dev>
In-Reply-To: <257172@nixpkgs.nixlore.dev>
References: <257172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257172#issuecomment-3486900389
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(though runAsRoot requires kvm, giving me `560.1 error: a 'x86_64-linux' with features {kvm} is required to build '/nix/store/….drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, nixos-test, uid-range}` when I tried to build it from within docker)
