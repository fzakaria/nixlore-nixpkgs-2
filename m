From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: bail upon seeing git dependencies with install scripts
Date: Wed, 07 Dec 2022 19:30:03 +0000
Message-ID: <204877.c1341485675@nixpkgs.nixlore.dev>
In-Reply-To: <204877@nixpkgs.nixlore.dev>
References: <204877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204877#issuecomment-1341485675
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is an example of a dependency that it breaks for?

https://github.com/mongodb-js/electron-notarize, depended on by https://github.com/mongodb-js/mongosh.
