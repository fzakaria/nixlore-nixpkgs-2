From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.Libsystem: add definitions TARGET_OS_{IOS,WATCH,BRIDGE,TV,SIMULATOR,NANO} to TargetConditionals.h
Date: Thu, 17 Jun 2021 15:11:44 +0000
Message-ID: <127229.c863324088@nixpkgs.nixlore.dev>
In-Reply-To: <127229@nixpkgs.nixlore.dev>
References: <127229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127229#issuecomment-863324088
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple doesn't want these to be defined on non-apple compilers, and we are using vanilla clang, so we should not be expected to have those. But we also don't want to experience unnecessary breakages in the software that expects these to be defined.
