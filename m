From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv/bundlerApp binstubs fail when invoked from a binstub with a different Gemfile
Date: Thu, 28 Jan 2021 23:10:45 +0000
Message-ID: <110974.c769459790@nixpkgs.nixlore.dev>
In-Reply-To: <110974@nixpkgs.nixlore.dev>
References: <110974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110974#issuecomment-769459790
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My coworker says clearing `GEM_ROOT` bypasses the error, and clearing both `GEM_HOME` and `GEM_PATH` but leaving `GEM_ROOT` does not. So it sounds like we technically only need to clear `GEM_ROOT`, but should probably clear all 3 to be sure.
