From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Sun, 15 Aug 2021 21:57:44 +0000
Message-ID: <108496.c899115110@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-899115110
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, darwin stdenv still builds on 7affe0cd8ac5442a4448babfca1d51e6a7159b55. I'll try again on the merge commit 5c8f127438ae022affc4327f66d3680a60025d63 just to be sure. Let me know if there are any potentially problematic packages beyond stdenv we should check up on.

Update: darwin stdenv builds on 5c8f127438ae022affc4327f66d3680a60025d63
