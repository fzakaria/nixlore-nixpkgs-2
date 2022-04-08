From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: Patch HTTP request smuggling issue
Date: Fri, 08 Apr 2022 21:41:00 +0000
Message-ID: <167415.r936999281@nixpkgs.nixlore.dev>
In-Reply-To: <167415@nixpkgs.nixlore.dev>
References: <167415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167415#pullrequestreview-936999281
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks quite sensible - the change to the actual code is relatively small.

Got the tests working just enough to ensure the newly added tests and changed tests all pass on nixos x86_64 & macos 10.15

Reviewed-by: risicle <risicle@users.noreply.github.com>
