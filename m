From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.13.1 -> 1.13.2
Date: Tue, 24 Jan 2023 10:25:02 +0000
Message-ID: <212273.c1401693649@nixpkgs.nixlore.dev>
In-Reply-To: <212273@nixpkgs.nixlore.dev>
References: <212273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212273#issuecomment-1401693649
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue I've been having with previous version of autorandr since recent nixpkgs upgrade:

```
'>=' not supported between instances of 'Version' and 'Version' autorandr
```

With this version, works again as expected.
