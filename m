From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Thu, 22 Apr 2021 17:59:49 +0000
Message-ID: <119904.c825066694@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#issuecomment-825066694
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the drbd-utils 9.x compatible with the 8.4.x kmods that are intree? AFAIK recent 9.x versions have not been upstreamed into the Linux kernel.

@mweinelt The drbd-utils 9.x [compilation options](https://github.com/LINBIT/drbd-utils/blob/2b895682d20cb3f804f4ec4b30297f67cec3827a/configure.ac#L62) to disable support for 8.3 and 8.4 so I assume that means it is backward compatible. I am in the process of testing it still though.
