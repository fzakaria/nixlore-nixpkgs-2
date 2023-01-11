From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 11 Jan 2023 10:56:47 +0000
Message-ID: <208023.c1378571256@nixpkgs.nixlore.dev>
In-Reply-To: <208023@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#issuecomment-1378571256
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Send2Trash version in nixpkgs is `1.8.1b0`, whereas TUFIManager is looking for an exact match on version `1.8.0`. Take a look at the section "Using pythonRelaxDepsHook" in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/).
