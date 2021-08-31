From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Tue, 31 Aug 2021 16:43:46 +0000
Message-ID: <135948.c909404336@nixpkgs.nixlore.dev>
In-Reply-To: <135948@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#issuecomment-909404336
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`protonup = with python3Packages; toPythonApplication protonup;` takes care that's exposed as CLI tool. 

If you want it "as tool only" then you should use `python3.pkgs.buildPythonApplication rec {` (see "[15.21.2.3.2. buildPythonApplication function](https://nixos.org/manual/nixpkgs/stable/#reference)".
