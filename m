From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janusgraph: use upstream binary scripts
Date: Mon, 19 Jun 2023 09:05:57 +0000
Message-ID: <237644.c1596800887@nixpkgs.nixlore.dev>
In-Reply-To: <237644@nixpkgs.nixlore.dev>
References: <237644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237644#issuecomment-1596800887
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ners I did some updates to this PR:
- Added the dependencies required by the bash script, and prepend those to PATH in the wrapper script
- Since we require jdk11, which is not the default jdk in nixpkgs, I think it makes more sense to use `jdk11_headless` instead of `jdk11`
