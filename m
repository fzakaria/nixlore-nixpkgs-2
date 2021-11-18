From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Update nodePackages with node2nix 1.10.0
Date: Thu, 18 Nov 2021 19:53:11 +0000
Message-ID: <146440.c973208281@nixpkgs.nixlore.dev>
In-Reply-To: <146440@nixpkgs.nixlore.dev>
References: <146440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146440#issuecomment-973208281
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Yes I've added an option to handle Node.js 16.x out of the box. Some of the stuff that I need seems to work, but we still have to see how well the integration works.

I also intend make the modifications so that we can package for Node.js 16.x. We probably should start with a small set of packages first and then gradually expand it.
