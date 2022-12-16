From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot-builder.py: ignore profile names with invalid chars
Date: Fri, 16 Dec 2022 20:03:03 +0000
Message-ID: <114637.c1355522108@nixpkgs.nixlore.dev>
In-Reply-To: <114637@nixpkgs.nixlore.dev>
References: <114637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114637#issuecomment-1355522108
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this patch is not restrictive enough since it ignores errors such as "not enough space available" which are not related to the initial issue.

I proposed https://github.com/NixOS/nixpkgs/pull/206445 but it would be really nice if I could get some help to validate my PR: i didn't run it yet.
