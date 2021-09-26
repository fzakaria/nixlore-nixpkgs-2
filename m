From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Sun, 26 Sep 2021 21:53:45 +0000
Message-ID: <139542.c927378308@nixpkgs.nixlore.dev>
In-Reply-To: <139542@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#issuecomment-927378308
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good. Could still do with a `pythonImportsCheck = [ "pydeck" ];` in case at some point in the future we need to disable the tests for some reason.
