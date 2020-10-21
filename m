From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Wed, 21 Oct 2020 12:04:08 +0000
Message-ID: <101096.c713520013@nixpkgs.nixlore.dev>
In-Reply-To: <101096@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713520013
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For filtering we can make it accept a `cleanSourceWith` result in addition to paths.
I had that in mind when reviewing it, but I dismissed it because I couldn't think of a good place to document unimplemented features. I guess I could have suggested an inline comment.
