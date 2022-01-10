From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarlz: 0.21 -> 0.22
Date: Mon, 10 Jan 2022 15:15:20 +0000
Message-ID: <153891.c1008973022@nixpkgs.nixlore.dev>
In-Reply-To: <153891@nixpkgs.nixlore.dev>
References: <153891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153891#issuecomment-1008973022
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and works on Linux.

On Darwin tests are failing. Maybe `doCheck = (!stdenv.isDarwin);` ?
