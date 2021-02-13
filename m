From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: is the code for kvm-intel/kvm-amd still needed?
Date: Sat, 13 Feb 2021 10:55:57 +0000
Message-ID: <112983.c778599453@nixpkgs.nixlore.dev>
In-Reply-To: <112983@nixpkgs.nixlore.dev>
References: <112983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112983#issuecomment-778599453
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked on my (intel) machine removing `kvm-intel` from `boot.kernelModules`, and it was still loaded.
