From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golint package doesn't build
Date: Fri, 08 Apr 2022 18:17:50 +0000
Message-ID: <167717.c1093158702@nixpkgs.nixlore.dev>
In-Reply-To: <167717@nixpkgs.nixlore.dev>
References: <167717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167717#issuecomment-1093158702
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok figured it out, in that buggy commit I moved the exclusion logic out of `getGoDirs` and did the exclusion in the for loop, but I only applied it for building and not tests. Fix incoming.
