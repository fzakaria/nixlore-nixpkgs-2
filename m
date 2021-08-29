From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: disable NEON on armv7l
Date: Sun, 29 Aug 2021 11:22:28 +0000
Message-ID: <136079.c907775153@nixpkgs.nixlore.dev>
In-Reply-To: <136079@nixpkgs.nixlore.dev>
References: <136079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136079#issuecomment-907775153
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you think a more fine-grained approach is beneficial, you could add a `neonSupport` flag in lib/systems/architectures.nix
