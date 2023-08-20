From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Sun, 20 Aug 2023 14:57:52 +0000
Message-ID: <250306.c1685305493@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1685305493
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I just checked, the [probably most relevant change](https://github.com/phiresky/ripgrep-all/commit/020000cc77d0d63c5a7b2871e6f22550b4dbc1a0#diff-2ed052dd4f13ac4841c1e3377b4c100faa9330c26d7ccbc30f971f3f87d9e30cL92) (which changes the options passed to pandoc, I believe from skimming the diff), cannot be applied stand-alone either, since the file does not exist in 0.9.6, which nixpkgs ships :(
