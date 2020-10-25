From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix qemu_test being used in normal VMs
Date: Sun, 25 Oct 2020 12:15:45 +0000
Message-ID: <101246.c716138398@nixpkgs.nixlore.dev>
In-Reply-To: <101246@nixpkgs.nixlore.dev>
References: <101246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101246#issuecomment-716138398
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah so I think this pr reintroduced the eval error which was supposed to be fixed by https://github.com/rnhmjoj/nixpkgs/commit/257855753073987160c293fdedc9d95a33cbc0e8#diff-ec9255f81e919804497f4a2ae13abd965816f4c519b08d037be851055ac53b4e ?
