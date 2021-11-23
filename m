From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: unbreak
Date: Tue, 23 Nov 2021 22:32:53 +0000
Message-ID: <146557.c977232779@nixpkgs.nixlore.dev>
In-Reply-To: <146557@nixpkgs.nixlore.dev>
References: <146557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146557#issuecomment-977232779
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've fixed this locally. It was due to this: https://github.com/NixOS/nixpkgs/pull/119444, where the jdk was changed to jdk11 (which doesn't work at all for mindustry). Will test the builds and fix it.
