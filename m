From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwl
Date: Fri, 28 Apr 2023 13:25:59 +0000
Message-ID: <228706.c1527562325@nixpkgs.nixlore.dev>
In-Reply-To: <228706@nixpkgs.nixlore.dev>
References: <228706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228706#issuecomment-1527562325
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because you updated your system, got a new libc, but are still using dwl objects linked against the old libc.

I don't think this is a Nixpkgs issue.
