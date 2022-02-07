From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: Use go 1.17
Date: Mon, 07 Feb 2022 00:09:42 +0000
Message-ID: <158207.c1030947675@nixpkgs.nixlore.dev>
In-Reply-To: <158207@nixpkgs.nixlore.dev>
References: <158207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158207#issuecomment-1030947675
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh - Looks like it is running out of file descriptors - hmmmm. I wonder if this test suite is flaky - If that isn't the case - lowering the parallelism might provide more file descriptors.
