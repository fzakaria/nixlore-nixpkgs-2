From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config should not create fileSystems entries for non-legacy ZFS mounts, unless needed by initrd
Date: Wed, 22 Mar 2023 12:22:42 +0000
Message-ID: <219772.c1479480925@nixpkgs.nixlore.dev>
In-Reply-To: <219772@nixpkgs.nixlore.dev>
References: <219772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219772#issuecomment-1479480925
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ne9z That's immaterial to whether or  not `nixos-generate-config` should add `fstab` entries for non-legacy mountpoints. It objectively shouldn't, regardless of your opinion on non-legacy mountpoints.

And FWIW, in *my experience*, non-legacy mountpoints are perfectly fine as long as you keep them out of `fstab`.
