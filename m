From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourseAllPlugins: init discourse-ldap-auth
Date: Thu, 12 Aug 2021 10:57:25 +0000
Message-ID: <132475.c897542208@nixpkgs.nixlore.dev>
In-Reply-To: <132475@nixpkgs.nixlore.dev>
References: <132475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132475#issuecomment-897542208
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have a fix for the `register_css` issue now. It's in #133611 and I've tested it against this PR and it builds fine and makes the CSS available as expected. The button CSS provided by this package is however overridden by other higher prioritized styles, so it doesn't really make any difference. However, if we can merge #133611 first, that would let us get rid of the patch, which I think would be preferable.
