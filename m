From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration tries to stop .mount units and fails
Date: Thu, 24 Aug 2023 07:37:02 +0000
Message-ID: <242737.c1691165545@nixpkgs.nixlore.dev>
In-Reply-To: <242737@nixpkgs.nixlore.dev>
References: <242737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242737#issuecomment-1691165545
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I look at the code again… it already looks correct. Can someone with this issue post a diff of their fstab?
Something like `diff -u /nix/var/nix/profiles/system-$(n - 1)-link/etc/fstab /etc/fstab` should do.
