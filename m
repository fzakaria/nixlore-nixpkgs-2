From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Treewide: change all occurrences of "name" to "pname-version"
Date: Thu, 19 Nov 2020 10:06:20 +0000
Message-ID: <104045.c730266195@nixpkgs.nixlore.dev>
In-Reply-To: <104045@nixpkgs.nixlore.dev>
References: <104045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104045#issuecomment-730266195
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's impossible for this to not trigger rebuilds since even in the simplest case, the builder gets after this change the new environment variable `pname` and `version` which weren't there before and unfortunately (without structuredAttrs I suppose) it's a change in the inputs.
