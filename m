From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: use pkgs.zlib instead of bundled zlib
Date: Fri, 08 Apr 2022 17:32:42 +0000
Message-ID: <167084.c1093119041@nixpkgs.nixlore.dev>
In-Reply-To: <167084@nixpkgs.nixlore.dev>
References: <167084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167084#issuecomment-1093119041
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 21.11 I assume we'll wait for upstream to release versions with updated bundled zlib?  I suspect that adding the external runtime dependency on zlib might be a bit intrusive for stable.
