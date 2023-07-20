From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ebusd: new package & module
Date: Thu, 20 Jul 2023 03:43:36 +0000
Message-ID: <243517.c1643060444@nixpkgs.nixlore.dev>
In-Reply-To: <243517@nixpkgs.nixlore.dev>
References: <243517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243517#issuecomment-1643060444
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it was just my repo, i wouldnt mind at all, but here people are relatively strict with the rules.

If you let me know what part is problematic, im happy to help on it.

You can use git reset --soft
This removes the commit but keeps the files.
Then for the first commit you can just stage the files from the package.
It has to be "ebusd: init at version_numver"
Then the second commit, just stage the files for the module with the title "nixos/ebusd: init module"

If there is any question you have regarding the process, id be happy to answer it .
