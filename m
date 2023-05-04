From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Thu, 04 May 2023 17:38:52 +0000
Message-ID: <229627.c1535161692@nixpkgs.nixlore.dev>
In-Reply-To: <229627@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#issuecomment-1535161692
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimum kernel version condition is to allow maximum compatibility, and you can see in other places that this is a common practice. The system can be configured for many Linux kernels ranging from 4.x to latest, even though they are not default for the release. Users should be able to build this module for every nixos supported kernel version, in this case the build breaks below 5.10 because of missing in tree dependencies so we must set that as the minimum version
