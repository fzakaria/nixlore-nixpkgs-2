From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: test /boot on ZFS
Date: Thu, 07 Dec 2023 19:15:54 +0000
Message-ID: <223412.c1845958640@nixpkgs.nixlore.dev>
In-Reply-To: <223412@nixpkgs.nixlore.dev>
References: <223412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223412#issuecomment-1845958640
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as upstream has documentation showing using a boot zfs pool, we should test it. This PR seems to fulfill that need. https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html

@ofborg test installer.separateBootZfs installer.zfsroot
