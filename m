From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gpapi: unbreak
Date: Sun, 09 May 2021 18:10:28 +0000
Message-ID: <122334.r655101049@nixpkgs.nixlore.dev>
In-Reply-To: <122334@nixpkgs.nixlore.dev>
References: <122334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122334#pullrequestreview-655101049
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license seems `gpl3Only`. `nixpkgs-hammering` will stop complaining :wink:

I don't think that we can run the [tests](https://github.com/NoMore201/googleplay-api/tree/master/test) as token seems to be needed. Could you add `doCheck = false;` and `pythonImportsCheck` please.
