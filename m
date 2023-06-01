From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Thu, 01 Jun 2023 01:27:45 +0000
Message-ID: <101229.c1571189705@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1571189705
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

10.13 or 13.x? That announcement is for a macOS 13 runner.

#229210 is working to add the 13.3 SDK plus others. It is dependent on #234710 to bump the LLVM in the Darwin stdenv because clang 11 isn’t able build the 13.3 SDK. The LLVM update will be to 15 or 16 (depending on the amount of breakage).
