From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6: installCheckPhase .bazelversion override
Date: Sat, 12 Aug 2023 06:20:03 +0000
Message-ID: <245860.r1574852701@nixpkgs.nixlore.dev>
In-Reply-To: <245860@nixpkgs.nixlore.dev>
References: <245860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245860#pullrequestreview-1574852701
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should remove the `.bazelversion` file instead, that seems simpler and addresses a lower cause in the stack.
