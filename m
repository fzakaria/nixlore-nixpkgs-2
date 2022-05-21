From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: correctly ignore tests
Date: Sat, 21 May 2022 14:43:37 +0000
Message-ID: <173892.c1133645768@nixpkgs.nixlore.dev>
In-Reply-To: <173892@nixpkgs.nixlore.dev>
References: <173892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173892#issuecomment-1133645768
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @lovesegfault 

I guess that's why you originally had an eval in there.  https://github.com/NixOS/nixpkgs/pull/172032/commits/efbb686d6a4f695c4248c23f5584112aae954b86  But the quotes aren't really necessary since there's no need to escape any of the file names in the beets source code.
