From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Disable tests that fail on ZFS with formD normalization
Date: Wed, 28 Sep 2022 19:25:06 +0000
Message-ID: <191423.c1261369595@nixpkgs.nixlore.dev>
In-Reply-To: <191423@nixpkgs.nixlore.dev>
References: <191423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191423#issuecomment-1261369595
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw I tried setting up a fresh instance using ZFS following the [guide recommended in the wiki](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS/1-preparation.html) (which sets normalization=formD), but immediately ran into issue https://github.com/NixOS/nixpkgs/issues/185882. This PR fixed it for me.
