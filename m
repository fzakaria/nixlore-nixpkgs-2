From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-parse: init at 1.2.0
Date: Wed, 30 Dec 2020 02:21:04 +0000
Message-ID: <107506.r559760438@nixpkgs.nixlore.dev>
In-Reply-To: <107506@nixpkgs.nixlore.dev>
References: <107506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107506#pullrequestreview-559760438
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with a random Windows binary, seems to work.

However I think leaving this in `pkgs/development/libraries/` kinda strange. Wouldn't it make more sense to put this in `pkgs/development/tools/`? :thinking:
