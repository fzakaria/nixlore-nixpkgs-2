From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamdeck-ui: add wrapGAppsHook dependency
Date: Sat, 23 Sep 2023 09:11:38 +0000
Message-ID: <256741.c1732262028@nixpkgs.nixlore.dev>
In-Reply-To: <256741@nixpkgs.nixlore.dev>
References: <256741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256741#issuecomment-1732262028
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still see the duplicate wrappers with the latest commit. You can use `ls -la result/bin/` to see them.

doh, slight brainfart from me, I missed that they were prefixed with dot. Will continue to look for a working solution that combines the qt and gtk wrappers. 👍🏻
