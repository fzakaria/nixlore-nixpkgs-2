From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.6.0 -> 0.7.1
Date: Fri, 27 Nov 2020 23:12:48 +0000
Message-ID: <105086.c735008751@nixpkgs.nixlore.dev>
In-Reply-To: <105086@nixpkgs.nixlore.dev>
References: <105086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105086#issuecomment-735008751
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, the test suite fails with the following output: [build.log](https://github.com/NixOS/nixpkgs/files/5605138/build.log)

I think you have hit a legitimate bug that is fixed in the 0.7.x branch. Hopefully 0.7.1 should be released in a week or two. But I personally don't think you need to get the zig test suite passing to package up the release (although I understand if that is policy).
