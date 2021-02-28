From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 23.1.4 -> 23.2.6, 22.3 -> 22.3.4.16, 21.3.8.3 -> 21.3.8.21
Date: Sun, 28 Feb 2021 23:53:33 +0000
Message-ID: <114589.c787549191@nixpkgs.nixlore.dev>
In-Reply-To: <114589@nixpkgs.nixlore.dev>
References: <114589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114589#issuecomment-787549191
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only broken thing at the latest commit is `tsung`, but it's also broken in `master` due to Python 2.7:

* https://hydra.nixos.org/job/nixpkgs/trunk/tsung.x86_64-darwin
