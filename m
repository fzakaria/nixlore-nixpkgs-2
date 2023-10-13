From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Fri, 13 Oct 2023 12:55:15 +0000
Message-ID: <216655.c1761475220@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1761475220
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @lovesegfault  @Madouura and @Flakebi 
Sorry. I'm not sure if I can manage to overlay the hip package. I probably can just copy the derivation and change it myself. But hip takes time to compile on my current system.

Still the missing soft links are an issue which should be fixed in the hip package itself.

Edit: And I don't want to print the whole cmake error which basically says that it can't find hip-targets.cmake. That error message is huge.
