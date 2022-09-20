From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexplain: init at 1.4
Date: Tue, 20 Sep 2022 12:14:17 +0000
Message-ID: <191465.c1252268092@nixpkgs.nixlore.dev>
In-Reply-To: <191465@nixpkgs.nixlore.dev>
References: <191465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191465#issuecomment-1252268092
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with this but shouldn't this be packaged as a library because it is a library in the first place? And then add an other callPackage to all-packages.nix to add the program "explain" while referencing the library package
