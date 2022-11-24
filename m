From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Thu, 24 Nov 2022 11:50:12 +0000
Message-ID: <201937.c1326343812@nixpkgs.nixlore.dev>
In-Reply-To: <201937@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#issuecomment-1326343812
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the test problem on darwin may be that `host localhost` fails in the sandbox, causing netlify to bind on all interfaces, but I haven't been able to confirm that yet.
