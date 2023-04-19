From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Wed, 19 Apr 2023 22:45:03 +0000
Message-ID: <226447.c1515475342@nixpkgs.nixlore.dev>
In-Reply-To: <226447@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#issuecomment-1515475342
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of scope for this PR but I'll give some thought to unifying these wrappers somewhat, there's a lot of repetition and the above use case could be handled with a neater interface (e.g., making something like `inherit (rWrappers.override {packages = ...;}) R radian` work).
