From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Thu, 24 Dec 2020 21:40:22 +0000
Message-ID: <107547.r558717656@nixpkgs.nixlore.dev>
In-Reply-To: <107547@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#pullrequestreview-558717656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ofborg fails because jdk14 is used as an input here https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/apache-directory-studio/default.nix#L1.
