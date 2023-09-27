From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: fix user group in tmpfiles rules
Date: Wed, 27 Sep 2023 21:38:04 +0000
Message-ID: <257719.c1738112010@nixpkgs.nixlore.dev>
In-Reply-To: <257719@nixpkgs.nixlore.dev>
References: <257719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257719#issuecomment-1738112010
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Prior to this commit the derivation assumed a user's primary group has the same name as the user themselves. This is standard on linux but not necessary (and indeed I believe not the default on NixOS).

WIP fix: https://github.com/NixOS/nixpkgs/pull/199705
