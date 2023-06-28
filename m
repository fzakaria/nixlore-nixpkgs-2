From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fmt: 9.1.0 -> 10.0.0
Date: Wed, 28 Jun 2023 05:57:28 +0000
Message-ID: <233330.c1610795429@nixpkgs.nixlore.dev>
In-Reply-To: <233330@nixpkgs.nixlore.dev>
References: <233330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233330#issuecomment-1610795429
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, I totally forgot about reviewing the failures.

I think we can solve most the breakages by pinning spdlog to fmt 9 https://github.com/NixOS/nixpkgs/pull/240270
