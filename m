From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use `hostPlatform.system` in `nixos-generate-config`
Date: Wed, 26 Apr 2023 10:53:09 +0000
Message-ID: <228133.r1401721622@nixpkgs.nixlore.dev>
In-Reply-To: <228133@nixpkgs.nixlore.dev>
References: <228133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228133#pullrequestreview-1401721622
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks ok.

I wonder if we should just put the value of `stdenv.hostPlatform.system` as a hardcoded value into the script instead. Asking nix itself seemed like the right thing, but I can't think of a realistic use case that needs to query nix at runtime.
