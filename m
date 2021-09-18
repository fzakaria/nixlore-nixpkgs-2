From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.7.0 -> 0.8.4
Date: Sat, 18 Sep 2021 13:33:26 +0000
Message-ID: <138270.c922277205@nixpkgs.nixlore.dev>
In-Reply-To: <138270@nixpkgs.nixlore.dev>
References: <138270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138270#issuecomment-922277205
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure the change is about adding `SystemConfiguration` to the inherit line in the all-packages file
then adding it as an argument inside `gitoxide/default.nix` then adding it in the optional dependencies.
Let me know if anything seems weird.
I've just tested that this change actually builds fine on darwin.
