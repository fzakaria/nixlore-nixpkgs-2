From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add avahi-discover
Date: Fri, 11 Nov 2022 04:03:23 +0000
Message-ID: <118657.c1311202628@nixpkgs.nixlore.dev>
In-Reply-To: <118657@nixpkgs.nixlore.dev>
References: <118657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118657#issuecomment-1311202628
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not impossible, but cumbersome: maybe adding a `withGui ? false` parameter, an alias: `avahi-gui = avahi.override { withGui = true ; };` to solve the circular dependency,
