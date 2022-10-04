From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: Remove the quadratic behavior in haskellPackages.ghcWithPackages
Date: Tue, 04 Oct 2022 14:48:13 +0000
Message-ID: <194391.c1267124186@nixpkgs.nixlore.dev>
In-Reply-To: <194391@nixpkgs.nixlore.dev>
References: <194391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194391#issuecomment-1267124186
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha, I'm just stupid. Simple mistake when copy pasting (I've refactored the `item.propagatedNativeBuildInputs or [ ]`  and missed the `item.val`).

It is a bit slower, `1.2s` to `1.5s`, but nothing dramatic.
