From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: update ruby version
Date: Wed, 27 Apr 2022 20:28:31 +0000
Message-ID: <170644.c1111450152@nixpkgs.nixlore.dev>
In-Reply-To: <170644@nixpkgs.nixlore.dev>
References: <170644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170644#issuecomment-1111450152
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh, is this really worth the effort? We'd need to
• maintain a patch
• fix stuff everytime Ruby in Nixpkgs gets bumped
• maintain testing logic only for that warning message to not come back.

I always ignored the error and figured, that there won't come too much bad stuff from it?
