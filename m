From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize "Mavenization" for all Gradle Builds
Date: Tue, 28 Feb 2023 11:04:29 +0000
Message-ID: <151524.c1447984247@nixpkgs.nixlore.dev>
In-Reply-To: <151524@nixpkgs.nixlore.dev>
References: <151524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151524#issuecomment-1447984247
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now where in the tree do such things live?

How about putting it to a new `gradle` subdirectory to [`pkgs/build-support`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support) or using the existing  [`pkgs/build-support/java`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/java) directory?
