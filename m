From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.trivial: Avoid evaluation and ${pkgs.path} dep
Date: Thu, 20 May 2021 10:54:21 +0000
Message-ID: <123597.c844979377@nixpkgs.nixlore.dev>
In-Reply-To: <123597@nixpkgs.nixlore.dev>
References: <123597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123597#issuecomment-844979377
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there is no super-nice way to do this because of the nix invocation necessary, but if it works and doesn’t depend on the nixpkgs path, that is better than before :+1:
