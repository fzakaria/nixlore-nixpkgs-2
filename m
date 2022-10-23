From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: fix build on darwin
Date: Sun, 23 Oct 2022 14:52:00 +0000
Message-ID: <197320.r1152321409@nixpkgs.nixlore.dev>
In-Reply-To: <197320@nixpkgs.nixlore.dev>
References: <197320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197320#pullrequestreview-1152321409
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Much better to conditionally patch-out the `g++` references in the `makefile`. WFM if I simply replace `g++` with `clang++`.
