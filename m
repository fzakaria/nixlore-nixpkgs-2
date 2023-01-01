From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: 0.6pre2 -> 0.6pre3
Date: Sun, 01 Jan 2023 13:54:26 +0000
Message-ID: <208553.c1368448304@nixpkgs.nixlore.dev>
In-Reply-To: <208553@nixpkgs.nixlore.dev>
References: <208553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208553#issuecomment-1368448304
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like https://github.com/tildearrow/furnace/commit/0eb02422d5161767e9983bdaa5c429762d3477ce which is the fix for CVE-2022-1289 does not apply cleanly on top of the 0.6pre1.5 version we have on 22.11. Bumping from 0.6pre1.5 to 0.6pre3 might be best but 0.6pre2 seems to be quite large: https://github.com/tildearrow/furnace/releases/tag/v0.6pre2
