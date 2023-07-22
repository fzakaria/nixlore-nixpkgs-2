From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Sat, 22 Jul 2023 12:47:46 +0000
Message-ID: <221156.r1542092456@nixpkgs.nixlore.dev>
In-Reply-To: <221156@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#pullrequestreview-1542092456
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you update this to 4.8.9, and also can you just vendor only the Cargo.lock for the GUI rather than both?

It seems unnecessary for the CLI and we really want to avoid copying in large files to nixpkgs when not necessary :)

Thank you!
