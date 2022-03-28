From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use `--enable-static-pie` only on supported platforms
Date: Mon, 28 Mar 2022 07:10:00 +0000
Message-ID: <129004.c1080278793@nixpkgs.nixlore.dev>
In-Reply-To: <129004@nixpkgs.nixlore.dev>
References: <129004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129004#issuecomment-1080278793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read the announcement for glibc 2.35 right, we'll be able to simply drop the flag, as it should be auto-enabled where supported.  /cc PR #165979
