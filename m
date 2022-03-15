From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.18rc -> 1.18
Date: Tue, 15 Mar 2022 21:09:28 +0000
Message-ID: <164292.c1068475829@nixpkgs.nixlore.dev>
In-Reply-To: <164292@nixpkgs.nixlore.dev>
References: <164292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164292#issuecomment-1068475829
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it just the two failed packages or are there other things needed?

The 1.17 -> 1.18 was incomplete as it was, it didn't change `buildGo{Module,Package}`. It will cause many rebuilds and likely lots of breakage that needs to be fixed or pinned. See https://github.com/NixOS/nixpkgs/pull/113230 as an example.

I'll open another PR for 1.17->1.18 bump. https://github.com/NixOS/nixpkgs/pull/164320
