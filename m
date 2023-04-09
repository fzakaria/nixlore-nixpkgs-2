From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Sun, 09 Apr 2023 17:07:49 +0000
Message-ID: <164515.c1501172221@nixpkgs.nixlore.dev>
In-Reply-To: <164515@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#issuecomment-1501172221
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi's suggestion of using `hash` instead of `sha256` is good, but the tests are not included in the tarball on PyPI, so there is no way they are going to run, and it is pointless to add `nose` as a dependency.
