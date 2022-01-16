From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sun, 16 Jan 2022 11:27:25 +0000
Message-ID: <155121.c1013858153@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1013858153
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mongodb 3.4.24 doesn't need python2 in the buildInputs at all and is the only one built by hydra, I fixed this up in https://github.com/NixOS/nixpkgs/pull/155194. I am only really interested in this since the unifi package does not work with a newer mongodb version.
