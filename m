From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: fix exec srv command not found
Date: Sun, 27 Mar 2022 10:56:06 +0000
Message-ID: <165588.c1079904863@nixpkgs.nixlore.dev>
In-Reply-To: <165588@nixpkgs.nixlore.dev>
References: <165588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165588#issuecomment-1079904863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please revert the last commit? Those directories might exist on Debian or other distros with custom installed binaries.
