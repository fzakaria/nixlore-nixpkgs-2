From: "tmward" <tmward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed build when installing Nix package manager from source
Date: Thu, 25 Mar 2021 23:10:35 +0000
Message-ID: <117389.c807694577@nixpkgs.nixlore.dev>
In-Reply-To: <117389@nixpkgs.nixlore.dev>
References: <117389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117389#issuecomment-807694577
X-GitHub-Login: tmward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, nevermind! I had failed to sanitize my pre-existing environment paths (which were in my bashr), which was causing conflicts. Everything is sorted now. Thank you again for the help, much appreciated.
