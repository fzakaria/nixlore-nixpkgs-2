From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-generate-config: include new device ID for virtio_scsi
Date: Mon, 31 Jan 2022 15:10:22 +0000
Message-ID: <123357.c1025862379@nixpkgs.nixlore.dev>
In-Reply-To: <123357@nixpkgs.nixlore.dev>
References: <123357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123357#issuecomment-1025862379
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dminuoso I'd really like to fix this, but I'm completely ignorant when it comes to Perl.

How would you test this code? Do you happen to know which packages to install with nix-shell to be able to run this code?
Also, I'd like to use `List::Util::first` to search for the device ID in the range `0x1000..0x107F`, is that module a dependency that we already have? Or should I do something specific for this?
