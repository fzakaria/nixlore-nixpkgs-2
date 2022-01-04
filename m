From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 23:51:45 +0000
Message-ID: <153496.c1005259988@nixpkgs.nixlore.dev>
In-Reply-To: <153496@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#issuecomment-1005259988
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things I didn't have a chance to review since the last changes.
`src` should be fetchFromGitHub now that we aren't downloading a binary release. 

I disagree with moving the tests, the `passthru.tests` exists for a reason and many derivations rely on themselves (note that it's not a circular dependency). Although there is a case to be made that being forced to create a $out file makes things more ugly and unnecessarily complicated.
I didn't have a chance to see for my own why 0.0.1 wouldn't work with testVersion.

I do appreciate the work though, @willcohen. Will open another PR when I have the time.
