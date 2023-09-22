From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: 1.17.1 -> 1.18.0
Date: Fri, 22 Sep 2023 19:34:49 +0000
Message-ID: <252325.c1731944924@nixpkgs.nixlore.dev>
In-Reply-To: <252325@nixpkgs.nixlore.dev>
References: <252325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252325#issuecomment-1731944924
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prosody test didn’t fail, but I’ve been seeing errors in the logs. The project’s maintainers tried to help me debug me the situation, with

```
Sep 23 01:15:55 unbound.queryNY6vePUev1l5	error	Resolver error: out of memory
Sep 23 01:15:55 unbound.queryitu_09eU9gCv	error	Resolver error: out of memory
Sep 23 01:15:55 unbound.queryvYQZshVpQokz	error	Resolver error: out of memory
Sep 23 01:16:13 unbound.query2ePAsnBddWWK	error	Resolver error: out of memory
Sep 23 01:38:46 unbound.queryqqdDNPSCgSja	error	Resolver error: out of memory
Sep 23 01:38:46 unbound.queryMd2zpyd_2sbl	error	Resolver error: out of memory
Sep 23 01:38:46 unbound.queryQ5d5WPNEVyac	error	Resolver error: out of memory
Sep 23 01:41:14 unbound.queryhxUp9aEitTB6	error	Resolver error: out of memory
Sep 23 02:22:55 unbound.querywavOBOtGqrll	error	Resolver error: out of memory
```
