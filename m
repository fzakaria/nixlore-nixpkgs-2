From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: failed to load iris driver due to glibc
Date: Wed, 15 Feb 2023 16:29:11 +0000
Message-ID: <216361.c1431643906@nixpkgs.nixlore.dev>
In-Reply-To: <216361@nixpkgs.nixlore.dev>
References: <216361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1431643906
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were right! kind of. I was using an overlay that was based on an older nixpkgs. I had to rebase that on the current master and now it works.
