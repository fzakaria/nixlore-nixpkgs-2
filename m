From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Tue, 28 Mar 2023 19:30:12 +0000
Message-ID: <223168.rc1151068426@nixpkgs.nixlore.dev>
In-Reply-To: <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.patch.5cc9cef25d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1151068426
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/x86_64-unknown-none.json b/pkgs/applications/virtualization/rust-hypervisor-firmware/x86_64-unknown-none.json
> @@ -0,0 +1,20 @@
> +{
> +  "llvm-target": "x86_64-unknown-none",

is there a reason for this very custom target?
shouldn't that be just the UEFI target?
