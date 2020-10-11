From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: Fix build
Date: Sun, 11 Oct 2020 23:40:08 +0000
Message-ID: <99076.c706786609@nixpkgs.nixlore.dev>
In-Reply-To: <99076@nixpkgs.nixlore.dev>
References: <99076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99076#issuecomment-706786609
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But is it really less work to explain the squashing machinery each time and having to revisit the PR at a later time than to simply choose the right button (especially - as in this case - if the changes are from yourself basically?

It is less work the first time. But it's more to set expectations, so that further contributions are easier to review.

Also avoids having to do, "it was okay in this one previous PR because it was only meant to be a single commit, so i could squash it. But in this one you have 2 package additions and a version bump, so that's not something I can easily do from github."
