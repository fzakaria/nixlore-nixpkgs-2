From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs builds different on my system, compared to inside a docker container
Date: Mon, 24 Apr 2023 19:11:15 +0000
Message-ID: <227804.c1520690941@nixpkgs.nixlore.dev>
In-Reply-To: <227804@nixpkgs.nixlore.dev>
References: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804#issuecomment-1520690941
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not provide you with nixpkgs version alas. Please try: `nix-instantiate --eval -E "(import <nixpkgs> {}).lib.version"` rather.
