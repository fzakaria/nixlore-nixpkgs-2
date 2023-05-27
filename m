From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Sat, 27 May 2023 13:28:39 +0000
Message-ID: <213202.c1565421128@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1565421128
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this is merged, is it planned to bump llvmPackages from 11 to 15 on Linux? 

Or to put it another way, what should Darwin be doing to track this? The stdenv currently hardcodes a version (11.1.0). #229786 decouples the version used in the stdenv from the one in the bootstrap LLVM, so it should be able to track the latest more easily. I’m implementing the bump by updating llvmPackages on Darwin, but I’d like to follow whatever the recommended pattern is for tracking the latest LLVM if that is intended to stay at the minimally supported version.
