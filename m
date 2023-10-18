From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:48:29 +0000
Message-ID: <228099.r1686060349@nixpkgs.nixlore.dev>
In-Reply-To: <228099@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#pullrequestreview-1686060349
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great PR overall! General tip: Because there are so many new packages, it'd be nice to test them on Darwin with ofborg as well. You could trigger that automatically if all the commits' messages' titles will be change from `python3Packages...` to `python311Packages...`. Only the latest is directly evaluated by Hydra, and ofborg counts on that as well.

Also, sorry for waiting so long for a review. We'll sure get all of these packages as quick as possible.

P.S There's a small, trivial merge conflict.
