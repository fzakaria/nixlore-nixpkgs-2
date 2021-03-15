From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.dockertools.buildLayeredImage: support custom layer packing strategies
Date: Mon, 15 Mar 2021 18:33:10 +0000
Message-ID: <116446.c799653372@nixpkgs.nixlore.dev>
In-Reply-To: <116446@nixpkgs.nixlore.dev>
References: <116446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116446#issuecomment-799653372
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The popularity sorting should be part of the pluggable strategy. @adrian-gierakowski is working on a strategy that's based on iterative closure splitting instead of the popularity algorithm. See https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-794179817
