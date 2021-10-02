From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.9 doesn't detect libraries installed using withPackages
Date: Sat, 02 Oct 2021 16:03:44 +0000
Message-ID: <140174.c932775716@nixpkgs.nixlore.dev>
In-Reply-To: <140174@nixpkgs.nixlore.dev>
References: <140174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140174#issuecomment-932775716
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@applePrincess that's because you use nix-shell. if I use nix-shell, I dont have the issue as well. It only occurs when I try to install libraries with home-manager
