From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tasks/encrypted-devices: fix resume from encrypted swap
Date: Thu, 29 Sep 2022 13:06:35 +0000
Message-ID: <193134.c1262252208@nixpkgs.nixlore.dev>
In-Reply-To: <193134@nixpkgs.nixlore.dev>
References: <193134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193134#issuecomment-1262252208
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test this in `nixos/tests/hibernate.nix`. You could add a large tmpfs with random data to force some swapping.
