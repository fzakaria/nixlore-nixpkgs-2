From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pygobject-stubs: init at 2.8.0
Date: Thu, 17 Aug 2023 23:01:57 +0000
Message-ID: <249663.c1683087017@nixpkgs.nixlore.dev>
In-Reply-To: <249663@nixpkgs.nixlore.dev>
References: <249663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249663#issuecomment-1683087017
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there are no tests, please add `doCheck = false;` with a comment and `pythonImportsCheck` is possible.

I have added `doCheck = false`. I don't think there's actually anything to import here though, as this package only provides type annotations for other modules.
