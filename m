From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 515.86.01 -> 525.60.11
Date: Fri, 02 Dec 2022 12:51:33 +0000
Message-ID: <203522.c1335183633@nixpkgs.nixlore.dev>
In-Reply-To: <203522@nixpkgs.nixlore.dev>
References: <203522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203522#issuecomment-1335183633
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver currently breaks `nvidia-vaapi-driver` and causes any application that tries to use `libva` to exit when it tries to initialize.

#204104 should be merged before this PR to fix this.
