From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nextcloudPackages: init and update various
Date: Tue, 10 Jan 2023 15:58:37 +0000
Message-ID: <210015.c1377486282@nixpkgs.nixlore.dev>
In-Reply-To: <210015@nixpkgs.nixlore.dev>
References: <210015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210015#issuecomment-1377486282
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, ended up being a backport of #210020; I was afraid that the generator script would yield different results on `master` and `release-22.11`, and I wanted to be faithful to their output, not just blindly backport the results from master, if there was drift. as such, thus this was submitted first, but when I saw they were the same, rebased this into a trivial backport.

let me know what the suggestion for this type thing is in the future, considering some of the generator scripts will be different between stable and unstable.
