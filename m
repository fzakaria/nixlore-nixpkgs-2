From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails to build gdal from source on WSL, nixpkgs 22.05
Date: Fri, 28 Oct 2022 21:38:00 +0000
Message-ID: <198161.c1295490890@nixpkgs.nixlore.dev>
In-Reply-To: <198161@nixpkgs.nixlore.dev>
References: <198161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198161#issuecomment-1295490890
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool - looking into this made me realize we have to do a bump to gdal 3.5 and use cmake for building before we end up in a sticky situation with an unexpected security fix (#179406), so I'll probably see if I can jam the java bindings in after that's all merged.
