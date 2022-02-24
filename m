From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] survex: 1.2.44 -> 1.4.1
Date: Thu, 24 Feb 2022 18:10:28 +0000
Message-ID: <160899.c1050124066@nixpkgs.nixlore.dev>
In-Reply-To: <160899@nixpkgs.nixlore.dev>
References: <160899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160899#issuecomment-1050124066
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b Why was this merged when no runtime testing has been performed on the packages? Could we not have waited? You have no idea whether this code works now. This treewide Nixpkgs habit of assuming just because Python packages build with Python3 that it works is very bad practice. Can you please revert this change until testing has been performed?

Edit: (I had forgotten that this is not a Python program, and only needs Python3 to build. My bad. However, my concern still exists for real python programs where we're updating this stuff.)
