From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] k3s: 1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 08:41:09 +0000
Message-ID: <157004.c1029764079@nixpkgs.nixlore.dev>
In-Reply-To: <157004@nixpkgs.nixlore.dev>
References: <157004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157004#issuecomment-1029764079
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a draft PR up over here that seems to mostly work: https://github.com/NixOS/nixpkgs/pull/158089

It switches to `buildGoModule`, and it feels mildly better than the previous derivation, but it still has a couple patches, and still feels somewhat complicated.

My current plan is to fix the few remaining bits (which I've noted on that draft PR), switch my own k3s cluster to it, and if those things both go well I'll move it out of draft.
