From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moodle: add missing PHP module
Date: Wed, 30 Sep 2020 22:07:50 +0000
Message-ID: <99163.c701672622@nixpkgs.nixlore.dev>
In-Reply-To: <99163@nixpkgs.nixlore.dev>
References: <99163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99163#issuecomment-701672622
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My local master is on a7f375d3354af159eab45896e012fb9e856b93cb. Found this issue while scrolling through the ZHF for 20.09. The Hydra [build](https://hydra.nixos.org/build/127989267/nixlog/7) for 20.09 fails on all architectures. It was possible for me to reproduce the same error also on the master branch. Adding the filter extensions solves the problem, which makes sense based on the error message.
