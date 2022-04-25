From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix failing build on Darwin
Date: Mon, 25 Apr 2022 17:51:45 +0000
Message-ID: <170291.r952244424@nixpkgs.nixlore.dev>
In-Reply-To: <170291@nixpkgs.nixlore.dev>
References: <170291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170291#pullrequestreview-952244424
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe the convention we use is to add `CoreServices` to the function arguments, and then add it to the callPackage argument set in top-level with `inherit`. If you search through top-level you'll see a better example -- apologies for the terrible explanation.
