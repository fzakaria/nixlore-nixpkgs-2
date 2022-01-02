From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Sun, 02 Jan 2022 20:50:32 +0000
Message-ID: <139333.c1003773252@nixpkgs.nixlore.dev>
In-Reply-To: <139333@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#issuecomment-1003773252
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn’t work as it needs to be able to write to that path for generateCaches iirc.

> On 2. Jan 2022, at 20:50, Naïm Favier ***@***.***> wrote:
> 
> ﻿
> mandoc.manPath should probably accept absolute paths too, for man pages outside of /run/current-system/sw.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you modified the open/close state.
