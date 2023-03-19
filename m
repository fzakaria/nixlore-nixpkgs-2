From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeweb: fix open & save crashing the application
Date: Sun, 19 Mar 2023 11:16:32 +0000
Message-ID: <152527.c1475215023@nixpkgs.nixlore.dev>
In-Reply-To: <152527@nixpkgs.nixlore.dev>
References: <152527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152527#issuecomment-1475215023
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @sikmir .

I've tested `keeweb` on the latest `master` branch and it seems that the issue is no longer present. https://github.com/NixOS/nixpkgs/pull/210556 introduced some changes, which includes the `wrapGAppsHook`. In this case, this PR is no longer needed so I'll close it.

Thank you for looking into it.
