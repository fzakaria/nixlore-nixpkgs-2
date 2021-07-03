From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set minor updates
Date: Sat, 03 Jul 2021 10:19:12 +0000
Message-ID: <127419.c873383089@nixpkgs.nixlore.dev>
In-Reply-To: <127419@nixpkgs.nixlore.dev>
References: <127419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127419#issuecomment-873383089
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nix-build -A conan` because jinja2 was bumped from 2.x to 3.x. Specifically 19581cb9619d58f76e10293b7a57aaf477db28d9.
