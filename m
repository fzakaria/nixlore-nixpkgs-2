From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Sat, 23 Jan 2021 03:57:19 +0000
Message-ID: <102168.c765860086@nixpkgs.nixlore.dev>
In-Reply-To: <102168@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#issuecomment-765860086
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an additional change to turn `error: undefined variable 'kdeApplications' at ...` into an informative message? Looks like the equivalent for `kdeApplications.dolphin-plugins` is now `plasma5Packages.dolphin-plugins`.
