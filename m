From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: simplify python27 meta override using lib.addMetaAttrs
Date: Sat, 24 Dec 2022 20:59:57 +0000
Message-ID: <207555.c1364583107@nixpkgs.nixlore.dev>
In-Reply-To: <207555@nixpkgs.nixlore.dev>
References: <207555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207555#issuecomment-1364583107
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also: how/why doesn't this not work as you expected, since I guess it worked enough for you to PR? Just curious :)

Since #201859 is not merged yet, it seemed to work. But once you add `meta.knownVulnerabilities` to `python27`, it doesn't.
