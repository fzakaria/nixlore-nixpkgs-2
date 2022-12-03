From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-22.05] botan2: Fix CVE-2022-43705
Date: Sat, 03 Dec 2022 16:52:04 +0000
Message-ID: <204288.c1336197073@nixpkgs.nixlore.dev>
In-Reply-To: <204288@nixpkgs.nixlore.dev>
References: <204288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204288#issuecomment-1336197073
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah last I looked basically none of the patch tools work with binary sections except git, and we don't want `fetchpatch` to depend on git.
