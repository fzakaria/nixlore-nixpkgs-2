From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: provide wrapper with firefoxLibName
Date: Wed, 17 Nov 2021 18:03:30 +0000
Message-ID: <121596.c971826135@nixpkgs.nixlore.dev>
In-Reply-To: <121596@nixpkgs.nixlore.dev>
References: <121596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121596#issuecomment-971826135
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 that example now fails to evaluate because it presumably wasn't meant to work:
```
error: Nix addons are only supported in Firefox ESR
```
