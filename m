From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zld fails to build
Date: Tue, 06 Sep 2022 19:47:42 +0000
Message-ID: <189952.c1238582830@nixpkgs.nixlore.dev>
In-Reply-To: <189952@nixpkgs.nixlore.dev>
References: <189952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189952#issuecomment-1238582830
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the hash in #188830 is invalid somehow, and nobody caught it since OfBorg and Hydra don't build this package, and nobody built it on Darwin to make sure.

@astutecat How did you get `1rzdcrky0dl9n7niv39a5gc7q7rwl8jv6h77nvm6gwdymkjf2973`, did you test building the package with that hash?
