From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add clientOnly / docker-client
Date: Thu, 27 May 2021 09:10:23 +0000
Message-ID: <124561.r669925389@nixpkgs.nixlore.dev>
In-Reply-To: <124561@nixpkgs.nixlore.dev>
References: <124561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124561#pullrequestreview-669925389
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`passthru.tests` is wrong when `clientOnly` is `true`.
For testing, we should add an option to the docker module not to add `cfg.package` to the `systemPackages`. We can then parameterize the docker test and run it with `docker-client` in `systemPackages`.
