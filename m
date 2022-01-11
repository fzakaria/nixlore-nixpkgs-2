From: "epsy" <epsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.repeated_test: remove
Date: Tue, 11 Jan 2022 21:32:50 +0000
Message-ID: <154656.c1010378359@nixpkgs.nixlore.dev>
In-Reply-To: <154656@nixpkgs.nixlore.dev>
References: <154656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154656#issuecomment-1010378359
X-GitHub-Login: epsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As maintainer of `repeated_test`, I'm confident `unittest2` can be removed as a dependency (in favor of the built-in `unittest`) and become compatible with 3.10 (and drop Python 2.7 in the process).  How soon is this needed?
