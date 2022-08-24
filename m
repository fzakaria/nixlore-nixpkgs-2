From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apr: fix cross compile
Date: Wed, 24 Aug 2022 06:55:43 +0000
Message-ID: <188116.c1225278261@nixpkgs.nixlore.dev>
In-Reply-To: <188116@nixpkgs.nixlore.dev>
References: <188116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188116#issuecomment-1225278261
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are default for linux x86_64?

The original PR didn't have enough answers to the configure tests. I went through and made sure the answers match the native builds for both x86_64-linux and aarch64-linux. Also had to add a patch to get it to match. (The patch explains in detail)
