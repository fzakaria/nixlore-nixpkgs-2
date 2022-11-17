From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/attrsets: add concatMapAttrs
Date: Thu, 17 Nov 2022 13:46:22 +0000
Message-ID: <201527.c1318662971@nixpkgs.nixlore.dev>
In-Reply-To: <201527@nixpkgs.nixlore.dev>
References: <201527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201527#issuecomment-1318662971
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add one or two test cases to make sure we won't accidentally invert the priority of attributes in the case of colliding names.
