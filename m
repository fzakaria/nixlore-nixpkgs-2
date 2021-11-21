From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Sun, 21 Nov 2021 00:27:54 +0000
Message-ID: <142562.c974732159@nixpkgs.nixlore.dev>
In-Reply-To: <142562@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#issuecomment-974732159
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks like for some reason gRPC fails to build on `aarch64-linux` and jemalloc (a dependency of `arrow-cpp`) fails to build on `aarch64-darwin`. @veprbl any idea why that might be?
