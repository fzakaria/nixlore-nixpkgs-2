From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 23:44:58 +0000
Message-ID: <110405.c767184881@nixpkgs.nixlore.dev>
In-Reply-To: <110405@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#issuecomment-767184881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT fetchpatch still expects to be fetching a patchfile

Yeah, it is. I thought you are fetching a big patch in small parts instead of the entire patch at once but after taking a closer look at https://github.com/alpinelinux/aports/tree/master/main/elfutils it is clear that the patch are 7 files. Never mind then.
