From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: fix eval failure
Date: Sun, 23 Jul 2023 09:58:40 +0000
Message-ID: <244993.c1646798095@nixpkgs.nixlore.dev>
In-Reply-To: <244993@nixpkgs.nixlore.dev>
References: <244993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244993#issuecomment-1646798095
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is stateful, having a persistent disk image, but it is a package and it would be at least unusual for a package to have a stateVersion.
But most of all, things that happen in the builder VM aren't particularly stateful in ways that would warrant such an obnoxious configuration item.
