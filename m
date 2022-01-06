From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Thu, 06 Jan 2022 09:53:51 +0000
Message-ID: <149532.c1006425954@nixpkgs.nixlore.dev>
In-Reply-To: <149532@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#issuecomment-1006425954
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/153620 has a proposed fix. if that can't be merged quickly let's revert https://github.com/NixOS/nixpkgs/commit/fc614c37c653637e5475a0b0a987489b4d1f351d or set `documentation.nixos.options.splitBuild = false` by default
