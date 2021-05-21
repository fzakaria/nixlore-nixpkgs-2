From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Fri, 21 May 2021 05:44:33 +0000
Message-ID: <123298.c845670581@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-845670581
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A build/cmakeconfig.h file should be generated during the `configurePhase`:
https://github.com/WebKit/WebKit/blob/60dd2d1747c124d81f8cf9e2525720541f7189bf/Source/cmake/WebKitFeatures.cmake#L409-L426
And, according to the log, the build/ directory appears in the include path, so it should work.
