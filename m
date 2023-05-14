From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Move artifact installation logic to the wrapper
Date: Sun, 14 May 2023 06:26:43 +0000
Message-ID: <231675.r1425493199@nixpkgs.nixlore.dev>
In-Reply-To: <231675@nixpkgs.nixlore.dev>
References: <231675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231675#pullrequestreview-1425493199
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this idea. It makes sense for the wrapper to add platform artifacts if it's also doing other platform-specific things.

If we ever patch the `flutter` symlink resolution to build the artifact derivation separately, this will likely be done in the wrapper too.

Reviewed-by: hacker1024 <hacker1024@users.noreply.github.com>
