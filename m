From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: add default d3-flame-graph templates for flamegraph script
Date: Thu, 10 Nov 2022 16:46:03 +0000
Message-ID: <198028.c1310584341@nixpkgs.nixlore.dev>
In-Reply-To: <198028@nixpkgs.nixlore.dev>
References: <198028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198028#issuecomment-1310584341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build cargo-flamegraph
@ofborg build linuxPackages.perf
@ofborg build linuxKernel.packages.linux_6_0.perf
@ofborg build linuxKernel.packages.linux_5_15.perf
