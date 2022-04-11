From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RFC] types.listOf: actually validate the contents
Date: Mon, 11 Apr 2022 17:29:09 +0000
Message-ID: <168295.c1095333136@nixpkgs.nixlore.dev>
In-Reply-To: <168295@nixpkgs.nixlore.dev>
References: <168295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168295#issuecomment-1095333136
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, @Deep-Six was hitting a completely inscrutable error after doing `environment.systemPackages = [ pkgs.rust ]`, with `pkgs.rust` being a random attribute set of assorted Rust stuffs and _not_ a package.
