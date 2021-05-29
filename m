From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Sat, 29 May 2021 00:21:18 +0000
Message-ID: <120699.c850734049@nixpkgs.nixlore.dev>
In-Reply-To: <120699@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#issuecomment-850734049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I have no idea what this error means. `php80Extensions` Is PHP 8 right? So that's PHP7+ and there is the `pcre'` dependency, isn't that PCRE support?

No idea either. Upstream does not mention php 8.0. I think we should just set:

```
meta.broken = lib.versionAtLeast php.version "8";
```
