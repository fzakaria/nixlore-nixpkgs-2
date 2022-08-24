From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Wed, 24 Aug 2022 23:45:29 +0000
Message-ID: <187775.c1226606121@nixpkgs.nixlore.dev>
In-Reply-To: <187775@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#issuecomment-1226606121
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb looks like committing package.json as in https://github.com/NixOS/nixpkgs/pull/178441 unstuck it; however, it seems like the hashes for the envoy deps in `fetchAttrs` aren't stable -- they seem to change about every day, even when trying to build locally. did you ever run across this when you packaged it originally? anything look off with my formulation?
