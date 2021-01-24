From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerEnv: ignore bundler configuration file
Date: Sun, 24 Jan 2021 16:06:29 +0000
Message-ID: <110703.c766373810@nixpkgs.nixlore.dev>
In-Reply-To: <110703@nixpkgs.nixlore.dev>
References: <110703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110703#issuecomment-766373810
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash @manveru What do you think about adding `ENV['BUNDLE_IGNORE_CONFIG'] = '1'` in `gen-bin-stubs.rb`? It will fix https://github.com/NixOS/nixpkgs/issues/85989  (and probably a couple of others, too) and it looks like it might add isolation of the packaged applications from the user environment  but I don't know if this will break other things

Many thanks to @alypeng who debugged the issue and also proposed the fix
