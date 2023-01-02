From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: add earliestReleaseIsoDate and earliestReleaseIsoDateTime
Date: Mon, 02 Jan 2023 23:37:11 +0000
Message-ID: <208827.c1369272186@nixpkgs.nixlore.dev>
In-Reply-To: <208827@nixpkgs.nixlore.dev>
References: <208827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208827#issuecomment-1369272186
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That being said, as this is my first change to lib/trivial.nix:

- Is this actually useful?
- Does it belong in lib/trivial.nix?
- Is a "possibly in the future" build date more or less problematic than a build date with a UNIX timestamp of 0?
  - Should we use the previous nixpkgs release instead?
