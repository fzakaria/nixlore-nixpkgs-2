From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Thu, 28 Apr 2022 18:01:53 +0000
Message-ID: <167234.c1112506646@nixpkgs.nixlore.dev>
In-Reply-To: <167234@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#issuecomment-1112506646
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tested it and it worked fine on the old commit I was based on. Something between then and now confused gramps's resource dir resolution.

There's a patch on the `v5.2.0-dev2` tag that has more advanced resolution and resolved the issue so I pulled it in early. But the patch did break the tests for now
