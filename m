From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda nixos test: fix hello world program
Date: Mon, 22 Mar 2021 10:27:01 +0000
Message-ID: <116677.r617361085@nixpkgs.nixlore.dev>
In-Reply-To: <116677@nixpkgs.nixlore.dev>
References: <116677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116677#pullrequestreview-617361085
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. If you want:

* Make the `pkgs.writeText` call into a separate file
* Add this test to `passthru.tests` for agda and the standard library

Reviewed-by: turion <turion@users.noreply.github.com>
