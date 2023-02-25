From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gossa: init at 0.2.2
Date: Sat, 25 Feb 2023 18:50:12 +0000
Message-ID: <217698.r1314554100@nixpkgs.nixlore.dev>
In-Reply-To: <217698@nixpkgs.nixlore.dev>
References: <217698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217698#pullrequestreview-1314554100
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apparently the tests were failing because we can't run them in a sandboxed environment. Can you please replace your derivation with this [file](https://gist.github.com/azahi/72a4fe518a92cf7b718e6338c24e453c). I think I handled all issues in there.
