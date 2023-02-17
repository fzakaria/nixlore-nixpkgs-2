From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Fri, 17 Feb 2023 22:51:18 +0000
Message-ID: <212498.c1435368260@nixpkgs.nixlore.dev>
In-Reply-To: <212498@nixpkgs.nixlore.dev>
References: <212498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498#issuecomment-1435368260
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try using the `NIX_DEBUG` env var to see if the same flags are getting through to the compiler before and after.
