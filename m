From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.8.0 -> 2.8.1
Date: Thu, 28 Apr 2022 09:19:12 +0000
Message-ID: <170710.c1111961942@nixpkgs.nixlore.dev>
In-Reply-To: <170710@nixpkgs.nixlore.dev>
References: <170710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170710#issuecomment-1111961942
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, as mentioned on the PR https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855637118, we will need to fix the `update-source-version` to use `nix-prefetch-url` or something. The sublime one only works for me because I have aarch64 builder configured and there is no Darwin.
