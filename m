From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv/bundlerApp binstubs fail when invoked from a binstub with a different Gemfile
Date: Thu, 28 Jan 2021 01:28:54 +0000
Message-ID: <110974.c768697949@nixpkgs.nixlore.dev>
In-Reply-To: <110974@nixpkgs.nixlore.dev>
References: <110974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110974#issuecomment-768697949
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bundler also sets `RUBYLIB`, and we should probably clean that too in case the binary I'm executing has a different version of bundler than the one that previously executed.
