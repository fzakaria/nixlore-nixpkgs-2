From: "huuff" <huuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg-server fails to start on 22.05: "no screens found"
Date: Fri, 09 Dec 2022 09:45:16 +0000
Message-ID: <177775.c1344082921@nixpkgs.nixlore.dev>
In-Reply-To: <177775@nixpkgs.nixlore.dev>
References: <177775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177775#issuecomment-1344082921
X-GitHub-Login: huuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having the same problem, only 5.18 fixed it (not even 5.15) but that became impossible once it was removed for not being supported. Using the latest kernel (`pkgs.linuxPackages_latest`) solved it for me.
