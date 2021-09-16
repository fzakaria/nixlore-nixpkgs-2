From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyscf is broken
Date: Thu, 16 Sep 2021 12:06:39 +0000
Message-ID: <138127.c920843711@nixpkgs.nixlore.dev>
In-Reply-To: <138127@nixpkgs.nixlore.dev>
References: <138127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138127#issuecomment-920843711
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid this a known problem on PySCF side https://github.com/pyscf/pyscf/issues/1003. It is fixed in the alpha releases of PySCF. I will have a look if a backport of the h5py fix is doable.
