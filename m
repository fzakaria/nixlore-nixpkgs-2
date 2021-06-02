From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow 2.4 depends on h5py 2.10 but is packaged with h5py 3.2
Date: Wed, 02 Jun 2021 02:44:37 +0000
Message-ID: <124599.c852670612@nixpkgs.nixlore.dev>
In-Reply-To: <124599@nixpkgs.nixlore.dev>
References: <124599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124599#issuecomment-852670612
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we either:

1. Upgrade TF to 2.5, and backport that to 21.05 release
2. Downgrade h5py to version 2, and backport that to 21.05 release

At the moment TF on 21.05 release is broken  due not keras model loading.
