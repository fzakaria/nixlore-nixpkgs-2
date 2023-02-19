From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Sun, 19 Feb 2023 18:54:54 +0000
Message-ID: <216991.c1436064922@nixpkgs.nixlore.dev>
In-Reply-To: <216991@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#issuecomment-1436064922
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbb_2021_8 fails on i686-linux (32-bit) (https://github.com/oneapi-src/oneTBB/issues/1030) as reported before (https://github.com/NixOS/nixpkgs/pull/214762#issuecomment-1418288171)

this potential fix does not help, so i removed it again: 

https://github.com/davidak/nixpkgs/commit/317b125cfca0f0b62e347c87e33c40cd5cae6fed#diff-91a76027dc94eb552c6b234f638302d4e71d33b932bb3a5f61d70b7fbc185ed3R31-R33
