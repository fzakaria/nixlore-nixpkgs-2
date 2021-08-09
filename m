From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs-16_x: 16.5.0 -> 16.6.1
Date: Mon, 09 Aug 2021 03:50:36 +0000
Message-ID: <133214.c894932321@nixpkgs.nixlore.dev>
In-Reply-To: <133214@nixpkgs.nixlore.dev>
References: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214#issuecomment-894932321
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more details.
The problem with node 16.6 is that it introduces features not available in the sdks prior to 11 (which is the default for macos).

Somebody pointed to the commit where this was introduced in v8. There could be a chance of reverting that commit with a patch. I just haven't gotten to it yet.
