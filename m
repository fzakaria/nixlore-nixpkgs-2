From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ferdi silently fails to connect to internal server
Date: Fri, 06 Aug 2021 09:40:20 +0000
Message-ID: <130509.c894139243@nixpkgs.nixlore.dev>
In-Reply-To: <130509@nixpkgs.nixlore.dev>
References: <130509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130509#issuecomment-894139243
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has now been addressed in getferdi/sponsors-only#542

However I'm currently getting a segfault when running ferdi, both the version in nixos-21.05 and the latest ferdi nightly (`5.6.1-nightly.16`).
Can someone reproduce the segfault? I haven't been able to diagnose what is causing it and how to workaround.
