From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: add missing python library
Date: Sun, 15 Jan 2023 18:14:11 +0000
Message-ID: <210705.c1383216433@nixpkgs.nixlore.dev>
In-Reply-To: <210705@nixpkgs.nixlore.dev>
References: <210705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210705#issuecomment-1383216433
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add the error you saw in `ceph -s` […]?

Sure, updated the description.

> Can you add […] how you set up the dashboard?

I really only ran these commands via [this](https://git.sr.ht/~dermetfan/garnix/tree/2110434167bb63453061752bd4a68452c7e652b0/item/parts/nixosModules/services/ceph/mgr-dashboard.nix#L35,37) NixOS module:

```
ceph mgr module enable dashboard
ceph config set mgr mgr/dashboard/b/server_port 6780
```
