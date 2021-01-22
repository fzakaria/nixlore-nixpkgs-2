From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development/compilers: stdenv.lib -> lib
Date: Fri, 22 Jan 2021 17:27:23 +0000
Message-ID: <110465.c765569745@nixpkgs.nixlore.dev>
In-Reply-To: <110465@nixpkgs.nixlore.dev>
References: <110465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110465#issuecomment-765569745
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a channel blocker due to a deeply nested lib. https://hydra.nixos.org/build/135415084/nixlog/106

it was fixed in https://github.com/NixOS/nixpkgs/commit/59863dc3d7d549e853d9cfe705fe0ea975284eaa
