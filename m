From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Tue, 07 Nov 2023 10:33:27 +0000
Message-ID: <228051.c1798237837@nixpkgs.nixlore.dev>
In-Reply-To: <228051@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#issuecomment-1798237837
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tim-tx: I have opened [a pull request to the source of this pull request](https://github.com/tim-tx/nixpkgs/pull/1) to add the changes to the typing. With that providing keys other than "globalSection" or "sections" will fail. You could either fast-forward merge that, alternatively there is https://github.com/benaryorg/nixpkgs/commit/faacc3b370df00986005cba806b37c95f62195bd which contains the changes in a squashed manner that lists me as co-authoring.

@infinisil: If required I can add some "negative" tests that check for expected/wanted failures, however since none exist yet I would have to introduce some minor changes to the structure of the file, hence I first wanted to check back whether that is in fact desired.?
