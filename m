From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.standard-library: 1.7 -> 1.7.1
Date: Tue, 23 Nov 2021 08:31:10 +0000
Message-ID: <147061.c976264339@nixpkgs.nixlore.dev>
In-Reply-To: <147061@nixpkgs.nixlore.dev>
References: <147061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147061#issuecomment-976264339
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, to test whether everything works fine you can do:

@ofborg build agdaPackages.standard-library.passthru.tests

(See https://nixos.org/manual/nixpkgs/unstable/#maintaining-the-agda-package-set-on-nixpkgs)
