From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qtah*: Fix build and mark as unbroken
Date: Tue, 02 Mar 2021 00:43:27 +0000
Message-ID: <114791.c788452383@nixpkgs.nixlore.dev>
In-Reply-To: <114791@nixpkgs.nixlore.dev>
References: <114791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114791#issuecomment-788452383
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `qtah-generator` depends on `haskell-src`, `hoppy-std`, and `hoppy-generator`, which are all marked broken.  Could you mark these unbroken as well?
