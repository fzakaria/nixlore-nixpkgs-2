From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass*: build with Go with CL417615
Date: Mon, 25 Jul 2022 07:47:36 +0000
Message-ID: <182784.c1193704934@nixpkgs.nixlore.dev>
In-Reply-To: <182784@nixpkgs.nixlore.dev>
References: <182784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182784#issuecomment-1193704934
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now properly includes the revert for CL411617, CL417615.

Once that's merged, and master merged into staging, happy to send a PR there reverting this commit and shipping the patch in the go 1.18 expression itself.
