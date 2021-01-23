From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] re2: fix for pkgsStatic
Date: Sat, 23 Jan 2021 12:09:59 +0000
Message-ID: <110581.r574842317@nixpkgs.nixlore.dev>
In-Reply-To: <110581@nixpkgs.nixlore.dev>
References: <110581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110581#pullrequestreview-574842317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Not using `lib.optional` to avoid changing the `.drv` hash.

This is causing 26 rebuilds. Please do it properly.
