From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio fails to build on nixos-unstable
Date: Thu, 04 Nov 2021 08:03:11 +0000
Message-ID: <144580.c960532563@nixpkgs.nixlore.dev>
In-Reply-To: <144580@nixpkgs.nixlore.dev>
References: <144580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144580#issuecomment-960532563
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Click is not missing but is at 8.0.2 which platformio has explicitly blacklisted due to a regression. Bumping to 8.0.3 should resolve this.
