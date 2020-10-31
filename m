From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Sat, 31 Oct 2020 14:20:22 +0000
Message-ID: <101265.c719940503@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#issuecomment-719940503
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I'm not particularly opposed to changing it but it's not something that should be changed without warning.

The snipped I showed is what's documented in various places like the the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#custom-configuration), [wiki](https://nixos.wiki/wiki/Vim#Customizations), etc... and thus will be the way almost everybody configures it currently. Given that most of the references and usages are outside of nixpkgs I consider this part of the api that should go through a deprecation cycle if it's changed.
