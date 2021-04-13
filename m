From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/home-assistant: use override before overridePythonAttrs"
Date: Tue, 13 Apr 2021 20:16:59 +0000
Message-ID: <119191.c819024562@nixpkgs.nixlore.dev>
In-Reply-To: <119191@nixpkgs.nixlore.dev>
References: <119191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119191#issuecomment-819024562
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 
I don't really know much about the home assistant nixos tests.
Do I understand correctly, that the package tests (which we want to disable) run as part of the nixos tests, which are used to test the home assistant nixos module inside a vm?
So we count on the modules default package to have the tests enabled?
