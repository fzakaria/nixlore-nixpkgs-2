From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Thu, 05 Jan 2023 12:03:42 +0000
Message-ID: <208614.r1237276238@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#pullrequestreview-1237276238
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch seems good, and tbh I don't think GRUB1 tests failing is a big deal as 
1. You did not touch grub1 at all, those are purely grub2 upstream backports
2. GRUB1 is dead.

I'm still curious about the sb.c patch specifically but otherwise LGTM from a cursory look.
