From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: juliaup
Date: Tue, 17 Jan 2023 00:34:14 +0000
Message-ID: <184186.c1384698928@nixpkgs.nixlore.dev>
In-Reply-To: <184186@nixpkgs.nixlore.dev>
References: <184186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184186#issuecomment-1384698928
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah this is interesting. I started working on a PR that uses BinaryBuilder (#211162) for packaging julia in nix because building it against system dependencies is so error-prone. I assume this means new versions don't use BinaryBuilder anymore?
