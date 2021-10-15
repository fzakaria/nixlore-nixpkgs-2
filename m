From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 470.42.01 -> 495.29.05
Date: Fri, 15 Oct 2021 12:54:00 +0000
Message-ID: <141685.c944273551@nixpkgs.nixlore.dev>
In-Reply-To: <141685@nixpkgs.nixlore.dev>
References: <141685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141685#issuecomment-944273551
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think basically we're going to have to rebuild mesa and have it learn about some new GBM search dirs under /run/opengl

Sounds good to me.

But modifying mesa is kind of out-of-scope for this PR, and it will probably need to target staging. If this PR looks good, let's merge it, then do mesa changes in another.
