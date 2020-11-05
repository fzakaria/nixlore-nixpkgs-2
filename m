From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk+: refactor name
Date: Thu, 05 Nov 2020 08:42:28 +0000
Message-ID: <100947.c722231442@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947#issuecomment-722231442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 79b173c3583. Looks like we all, including CI use recent version of Nix that supports merging keys occurring multiple times.

It is a good example why we should follow standard ordering of attributes https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
