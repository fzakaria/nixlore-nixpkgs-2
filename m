From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two copies of dylibbundler
Date: Wed, 14 Apr 2021 13:06:22 +0000
Message-ID: <119385.c819502862@nixpkgs.nixlore.dev>
In-Reply-To: <119385@nixpkgs.nixlore.dev>
References: <119385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119385#issuecomment-819502862
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also keep both of you as maintainers.

I think the only decision left then is whether to call it "dylibbundler" or "macdylibbundler", given that you didn't find the one that was called "dylibbundler", but someone searching for "dylibbundler" *would* find "macdylibbundler", maybe it makes sense to call it "macdylibbundler"? Maybe leave a package alias so "dylibbundler" will continue to work as a package name. I don't know if we try to avoid package aliases or not.

I'm also happy to make the changes and submit a PR, just wanted to make sure I knew what should go in the PR first.
