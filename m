From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: strip libraries
Date: Thu, 22 Apr 2021 19:34:13 +0000
Message-ID: <115523.r642596534@nixpkgs.nixlore.dev>
In-Reply-To: <115523@nixpkgs.nixlore.dev>
References: <115523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115523#pullrequestreview-642596534
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I couldn't find a package to test this. `openapi-generator-cli` needs `org/xml/sax/InputSource`. Jitsi needs `java.util.logging`. These were `jre_headless` use cases, not `jre_minimal`. `jre_minimal` isn't used by nixpkgs itself atm. It's also a fairly new package.
If this breaks anything, the impact seems to be small.

Reviewed-by: roberth <roberth@users.noreply.github.com>
