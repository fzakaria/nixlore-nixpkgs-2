From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 28.0.3 -> 28.1.2, plugins fixes
Date: Fri, 11 Nov 2022 14:05:48 +0000
Message-ID: <200639.c1311732900@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1311732900
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On second glance it looks like plugins are doing a hard cutover in general so maybe this doesn't matter. Anyone using much of anything on v27 will need to pull from a previous version of nixpkgs either way.

That was exactly what I was thinking when preparing this PR. I think we'll just remove v27 because maintaining plugins for both version is just too much.
