From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Sat, 23 Oct 2021 21:19:02 +0000
Message-ID: <142236.c950217386@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-950217386
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also harder to verify release tarballs, because a minor version change (or different implementation) in any of the tools used to generate it will likely result in a different hash and make it impossible to compare your local release tarball with the one found upstream.
