From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Tue, 28 Jun 2022 18:13:21 +0000
Message-ID: <179467.c1169062624@nixpkgs.nixlore.dev>
In-Reply-To: <179467@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#issuecomment-1169062624
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It's a tarball that contains a binary.

It'll be preferable to build the package from source instead of just using a prebuilt binary. We had a discussion about that [recently](https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906709200). I think building it would be relatively easy with `buildGoModule`.
