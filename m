From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: Fix issue with buildEnv using bin output
Date: Fri, 20 Aug 2021 07:30:02 +0000
Message-ID: <134818.c902494638@nixpkgs.nixlore.dev>
In-Reply-To: <134818@nixpkgs.nixlore.dev>
References: <134818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134818#issuecomment-902494638
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Can you explain why d355fc85f1f3ac65f7c3d1df7c4f209e0e155df1 shows different behavior? With this `aggregateModules` seems to use the `out` output for `v4l2loopback`.
