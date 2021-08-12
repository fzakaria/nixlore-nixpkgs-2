From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: fix runtime
Date: Thu, 12 Aug 2021 23:54:09 +0000
Message-ID: <133483.c898048531@nixpkgs.nixlore.dev>
In-Reply-To: <133483@nixpkgs.nixlore.dev>
References: <133483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133483#issuecomment-898048531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work if something in `propagatedBuildInputs` depends on Django. You should use `packageOverrides`.
