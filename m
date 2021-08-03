From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SQLTranslator: fix some scripts issues
Date: Tue, 03 Aug 2021 15:48:50 +0000
Message-ID: <131414.r721366049@nixpkgs.nixlore.dev>
In-Reply-To: <131414@nixpkgs.nixlore.dev>
References: <131414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131414#pullrequestreview-721366049
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, during the patch phase the scripts are in the `script/` subdirectory, not `bin/`. The following code appears to work for me (not tested on Darwin though)
