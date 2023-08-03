From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himitsu-firefox: mark as broken
Date: Thu, 03 Aug 2023 10:20:40 +0000
Message-ID: <231431.c1663724442@nixpkgs.nixlore.dev>
In-Reply-To: <231431@nixpkgs.nixlore.dev>
References: <231431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231431#issuecomment-1663724442
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

among other things, [this PR](https://github.com/NixOS/nixpkgs/pull/233892) packages the needed `hare-json` dependency to nixpkgs. no guarantees it'll work OOTB for `himitsu-firefox`, but i see that Alpine has both of these packages, and the `hare-json` over in that nixpkgs PR matches the version in Alpine, so it should be workable.
