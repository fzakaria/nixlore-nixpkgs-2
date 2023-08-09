From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/captive-browser: drop setcap wrapper for captive-browser
Date: Wed, 09 Aug 2023 16:29:38 +0000
Message-ID: <248131.c1671758371@nixpkgs.nixlore.dev>
In-Reply-To: <248131@nixpkgs.nixlore.dev>
References: <248131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248131#issuecomment-1671758371
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the capability is required universally in older kernels (before 5.7) and still in certain VRF-related scenarios: torvalds/linux@c427bfec18f2190b8f4718785ee8ed2db4f84ee6
