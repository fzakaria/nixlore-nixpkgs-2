From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless-ngx: fix module 1.10.2
Date: Tue, 27 Dec 2022 16:19:52 +0000
Message-ID: <207754.c1366022008@nixpkgs.nixlore.dev>
In-Reply-To: <207754@nixpkgs.nixlore.dev>
References: <207754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207754#issuecomment-1366022008
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry I misread your post. The NixOS test could have prevented merging the package update PR. Therefore I think the test is relevant in general. We could disable the test for now because it's more important to fix `master` (and could add NLTK support in another PR)
