From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/documentation.nix: Don't use toString on a path
Date: Fri, 28 Oct 2022 17:28:13 +0000
Message-ID: <198294.c1295264298@nixpkgs.nixlore.dev>
In-Reply-To: <198294@nixpkgs.nixlore.dev>
References: <198294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198294#issuecomment-1295264298
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused: `toString` should be actually preventing the copying of the path; it's the basis of several secrets handling mechanisms like https://github.com/NixOS/nixpkgs/pull/78640. Does this mean that `toString` will change with the lazy-tree Nix?
