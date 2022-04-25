From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: enable tests
Date: Mon, 25 Apr 2022 16:08:03 +0000
Message-ID: <169051.c1108767042@nixpkgs.nixlore.dev>
In-Reply-To: <169051@nixpkgs.nixlore.dev>
References: <169051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169051#issuecomment-1108767042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests on x86_64-darwin fail repeatedly: https://hydra.nixos.org/build/174629074

Any idea, or just tweak `doCheck` to exclude the platform?
