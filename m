From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] unbound: fix CVE-2022-30698 and CVE-2022-30699
Date: Wed, 03 Aug 2022 06:58:00 +0000
Message-ID: <184579.c1203559934@nixpkgs.nixlore.dev>
In-Reply-To: <184579@nixpkgs.nixlore.dev>
References: <184579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184579#issuecomment-1203559934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, the security researchers marked this a vulnerability because it allows (partially) evading domain take-downs (which could be done e.g. because malware is distributed from there or it's used as C&C).  The usual counter-argument is that malicious actors can register their names at places that won't do take-downs.

EDIT: similar "ghost domain" variants have been publicly known for many years &ndash; even those remain unfixed in BIND (and some others).
