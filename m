From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: clean up / reduce code repetition
Date: Sat, 26 Dec 2020 14:12:40 +0000
Message-ID: <107617.r558876600@nixpkgs.nixlore.dev>
In-Reply-To: <107617@nixpkgs.nixlore.dev>
References: <107617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107617#pullrequestreview-558876600
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems counterintuitive that `python3Packages.vtk` points to `python3Packages.vtk_7` while `pkgs.vtk` points to `pkgs.vtk_8`. Is there a good reason for that?
