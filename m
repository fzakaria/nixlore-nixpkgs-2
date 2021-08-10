From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 11:28:22 +0000
Message-ID: <133350.c895951285@nixpkgs.nixlore.dev>
In-Reply-To: <133350@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#issuecomment-895951285
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 no. fetchzip ignores the `name` parameter and uses the basename of the URL anyway. (The issue is caused by [this `mv`](https://github.com/NixOS/nixpkgs/pull/133350/files#diff-098018f8e8d914136c9ff7678de949944ede7c57e7db3e4c760483ae5466d6cdL33-L34).)
