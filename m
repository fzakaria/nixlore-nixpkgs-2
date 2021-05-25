From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Nikola: disable failing test
Date: Tue, 25 May 2021 07:55:53 +0000
Message-ID: <124320.c847640436@nixpkgs.nixlore.dev>
In-Reply-To: <124320@nixpkgs.nixlore.dev>
References: <124320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124320#issuecomment-847640436
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try whether it actually works on Darwin (see https://github.com/NixOS/nixpkgs/issues/32087):

@ofborg build python3.pkgs.Nikola
