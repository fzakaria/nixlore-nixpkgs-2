From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] nixops: fix dependencies
Date: Thu, 02 Dec 2021 18:52:45 +0000
Message-ID: <148255.c984905254@nixpkgs.nixlore.dev>
In-Reply-To: <148255@nixpkgs.nixlore.dev>
References: <148255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148255#issuecomment-984905254
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure does not occur when this is rebased on the non-staging release branch, so this should be safe to merge and will be buildable once the underlying problem that is already on staging is fixed.
