From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccal: init at 2.5.3
Date: Thu, 16 Feb 2023 09:36:43 +0000
Message-ID: <216604.c1432790729@nixpkgs.nixlore.dev>
In-Reply-To: <216604@nixpkgs.nixlore.dev>
References: <216604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216604#issuecomment-1432790729
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Any particular reason not to use upstream's `make install` and `make install-man`?
2. `ccalpdf` has a `PATH`-based dependency on `ps2pdf` (which makes it totally fail to work on my system). That should probably be made into an absolute path. The reference to `ccal` in the same script should ideally be absolute as well.
