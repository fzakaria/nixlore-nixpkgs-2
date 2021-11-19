From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Fri, 19 Nov 2021 17:51:35 +0000
Message-ID: <119444.c974282158@nixpkgs.nixlore.dev>
In-Reply-To: <119444@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#issuecomment-974282158
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @tadfisher to review with respect to `gradle2nix` compatibility. I tried to keep everything compatible:

 * `gradleGen` will default to `defaultJava = jdk8` if it's not given (but it would be a good idea to pass something better).
 * `gradleGen` is still exposed (even though I originally wanted to remove it).
