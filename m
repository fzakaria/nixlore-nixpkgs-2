From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add new_kernel_no_zfs image variants
Date: Fri, 23 Dec 2022 08:13:11 +0000
Message-ID: <207371.c1363721216@nixpkgs.nixlore.dev>
In-Reply-To: <207371@nixpkgs.nixlore.dev>
References: <207371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207371#issuecomment-1363721216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, history of the current new-kernel ISO not evaluating for long periods of time: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.iso_minimal_new_kernel.x86_64-linux/all

I like this.  I just wonder... in periods when ZFS does evaluate (and those seem not rare above), it would seem more "economical" to only alias to `iso_minimal_new_kernel` instead of building additional one, meaning no ZFS _guaranteed_.  (ISOs are relatively expensive for S3 and building on the farm.)

But I certainly don't want such a nit to block this.
