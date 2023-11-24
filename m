From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: use plasma5Packages everywhere for clarity
Date: Fri, 24 Nov 2023 11:59:10 +0000
Message-ID: <207722.c1825573223@nixpkgs.nixlore.dev>
In-Reply-To: <207722@nixpkgs.nixlore.dev>
References: <207722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207722#issuecomment-1825573223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we take all packages from plasma5Packages that would be a lot of code duplication. Also we don't want to mix libsForQt5, plasma5, kdeGear and kdeFrameworks as this makes cosntructing overrides without infinite recursion very hard.
