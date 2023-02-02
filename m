From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_3: remove
Date: Thu, 02 Feb 2023 02:06:47 +0000
Message-ID: <214090.c1413047576@nixpkgs.nixlore.dev>
In-Reply-To: <214090@nixpkgs.nixlore.dev>
References: <214090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214090#issuecomment-1413047576
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the updaters and they work with `bazel_self`, so I guess we used the older version to bootstrap the initial build. I think it's better like this since it stops us needing to keep all bazel versions to be able to bootstrap, even though when creating the package for a new major version it takes a bit more effort.
