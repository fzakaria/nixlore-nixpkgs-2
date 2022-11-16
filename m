From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Wed, 16 Nov 2022 07:18:16 +0000
Message-ID: <121513.c1316489251@nixpkgs.nixlore.dev>
In-Reply-To: <121513@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#issuecomment-1316489251
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry I just don't have time 😞 Feel free to take over this PR and use the commits in my fork above, it should be fairly clean to rebase from 22.05 to unstable.

To be clear, I run Xen from my nixpkgs fork, but I know there are untested parts in my update regarding qemu (which I don't use at all). Linux dom0, PV domUs and PVH domUs works fine though!

Would it be easier if I close this PR, someone else might feel more inclined to open a new one? 🙏
