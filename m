From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: update script fixed
Date: Sat, 26 Feb 2022 02:17:35 +0000
Message-ID: <161906.c1051467837@nixpkgs.nixlore.dev>
In-Reply-To: <161906@nixpkgs.nixlore.dev>
References: <161906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161906#issuecomment-1051467837
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could use `nix-prefetch` for this:

https://github.com/NixOS/nixpkgs/blob/9da97cd05ab519d0d293157ac33756dae3f3a1d6/pkgs/applications/networking/cluster/terraform-providers/update-provider#L149
