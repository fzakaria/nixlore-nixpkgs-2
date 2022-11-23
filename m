From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix callHackageDirect hash on nix 2.3
Date: Wed, 23 Nov 2022 23:31:40 +0000
Message-ID: <202583.c1325769822@nixpkgs.nixlore.dev>
In-Reply-To: <202583@nixpkgs.nixlore.dev>
References: <202583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202583#issuecomment-1325769822
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this makes sense, but would you be able to add a warning that explains to the user that they need to add a `sha256` argument in the format that the error message tells them?
