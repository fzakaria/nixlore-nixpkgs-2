From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lispPackages_new: fixed a bunch of packages
Date: Sun, 13 Nov 2022 16:01:02 +0000
Message-ID: <200573.c1312763586@nixpkgs.nixlore.dev>
In-Reply-To: <200573@nixpkgs.nixlore.dev>
References: <200573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200573#issuecomment-1312763586
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking. Yes, it crashes on sbcl due to too small default heap. The api breaking changes I mentioned will remedy this by allowing to set heap flags. In the meantime you could use ccl, which does not have this problem
