From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Sat, 02 Aug 2025 10:07:47 +0000
Message-ID: <89380.c3146406592@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-3146406592
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably worth revisiting ZFS dedup now that fast dedup is in the stable release (and doesn't have the heavy CPU/memory requirements): https://klarasystems.com/articles/introducing-openzfs-fast-dedup/

https://klarasystems.com/webinars/fast-dedup-with-zfs-smarter-storage-for-modern-workloads/ - people have successfully leveraged this for  savings in CI/container deployments.
