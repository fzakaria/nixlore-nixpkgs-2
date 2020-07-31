From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockertools: fix buildLayeredImage nix-store permissions
Date: Fri, 31 Jul 2020 07:42:32 +0000
Message-ID: <94243.r458975008@nixpkgs.nixlore.dev>
In-Reply-To: <94243@nixpkgs.nixlore.dev>
References: <94243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94243#pullrequestreview-458975008
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just one little detail: "priviliged" refers to containers that run with extra capabilities that could harm the host.
Otherwise looks good. Thank you for adding a test case!
