From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] build-support/gradle: init
Date: Wed, 31 May 2023 10:46:25 +0000
Message-ID: <235058.c1569955835@nixpkgs.nixlore.dev>
In-Reply-To: <235058@nixpkgs.nixlore.dev>
References: <235058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235058#issuecomment-1569955835
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what the scripts in `pkgs/build-support/gradle` do. I'd suggest commenting the arguments and also the Gradle magic going on there.

Also, I don't understand why there are so many lockfiles for dependencies. I thought that one lockfile per Gradle project would suffice?
