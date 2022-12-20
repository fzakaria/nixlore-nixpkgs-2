From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 20 Dec 2022 08:52:12 +0000
Message-ID: <203641.rc1053055472@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.2900974e7604@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.2900974e7604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1053055472
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images.xml b/doc/builders/images.xml
> @@ -10,4 +10,5 @@
>   <xi:include href="images/ocitools.section.xml" />
>   <xi:include href="images/snaptools.section.xml" />
>   <xi:include href="images/portableservice.section.xml" />
> + <xi:include href="images/makediskimage.section.xml" />

Did you change anything about the interface? Otherwise I would pull this out into its own PR.
