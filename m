From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove sri hashes
Date: Mon, 01 Jun 2020 15:35:32 +0000
Message-ID: <89308.c636927054@nixpkgs.nixlore.dev>
In-Reply-To: <89308@nixpkgs.nixlore.dev>
References: <89308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89308#issuecomment-636927054
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lowest release with SRI support is 2.2 (Jan 2019), if I look right, which is not that long.  Perhaps `minver.nix` should contain some hint about the lag we'll maintain here, e.g. it might say that we want at least two years margin.

Another issue is how to maintain the state; my suggestion: https://github.com/NixOS/ofborg/issues/513
