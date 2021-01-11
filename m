From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Mon, 11 Jan 2021 12:06:42 +0000
Message-ID: <108978.c757910160@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-757910160
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a pass with a secondary tool over files changed by this addressing left over `stdenv.lib.versionAtLeast` etc. usages could be worthwhile.
