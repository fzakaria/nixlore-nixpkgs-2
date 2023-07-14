From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables comment extension missing
Date: Fri, 14 Jul 2023 02:09:08 +0000
Message-ID: <242853.c1635162555@nixpkgs.nixlore.dev>
In-Reply-To: <242853@nixpkgs.nixlore.dev>
References: <242853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242853#issuecomment-1635162555
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we cannot elegantly add a dependency to a package to load kernel modules. I'm wondering though how Debian is loading these modules if iptables doesn't load them automatically.
