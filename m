From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Mon, 23 May 2022 09:59:36 +0000
Message-ID: <119444.c1134460566@nixpkgs.nixlore.dev>
In-Reply-To: <119444@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#issuecomment-1134460566
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR completely broke the `gradleGen` interface, breaking `gradle2nix` https://github.com/tadfisher/gradle2nix/issues/53
