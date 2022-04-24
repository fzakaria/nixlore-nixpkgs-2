From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octoprint fails to build due to recent change in black
Date: Sun, 24 Apr 2022 20:18:24 +0000
Message-ID: <165323.c1107911324@nixpkgs.nixlore.dev>
In-Reply-To: <165323@nixpkgs.nixlore.dev>
References: <165323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165323#issuecomment-1107911324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still, some package version of derivation seems to require black.

Black is almost never a runtime dependency. Most of the time it can be safely removed from any requires which safes us the hassle of pinning it or fixing issues.
