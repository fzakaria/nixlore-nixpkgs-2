From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixops: fix
Date: Tue, 11 Jan 2022 23:18:39 +0000
Message-ID: <154653.c1010453983@nixpkgs.nixlore.dev>
In-Reply-To: <154653@nixpkgs.nixlore.dev>
References: <154653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154653#issuecomment-1010453983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> nixops already has a few dependencies vendored. can we just move these packages into the nixops directory.?

Why would we? These are the last versions supporting Python 2 and I'm pretty sure nixops will be removed from Nixpkgs at the same time as python2.
