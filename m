From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 470.42.01 -> 495.29.05
Date: Fri, 15 Oct 2021 07:53:06 +0000
Message-ID: <141685.c944078514@nixpkgs.nixlore.dev>
In-Reply-To: <141685@nixpkgs.nixlore.dev>
References: <141685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141685#issuecomment-944078514
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think basically we're going to have to rebuild mesa and have it learn about some new GBM search dirs under /run/opengl

https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/9902/diffs (straight to the bottom for the relevant change)
