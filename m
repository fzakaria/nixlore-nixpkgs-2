From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixops: fix
Date: Tue, 11 Jan 2022 23:55:40 +0000
Message-ID: <154653.c1010483769@nixpkgs.nixlore.dev>
In-Reply-To: <154653@nixpkgs.nixlore.dev>
References: <154653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154653#issuecomment-1010483769
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nixops already has a few dependencies vendored. can we just move these packages into the nixops directory.?
> 
> Why would we? These are the last versions supporting Python 2 and I'm pretty sure nixops will be removed from Nixpkgs at the same time as python2.

I prioritize getting rid of python2 over getting rid of nixops. I really want to see python2Packages go away.
