From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psautohint: Disable flaky test_hashmap_old_version test
Date: Wed, 29 Mar 2023 12:56:55 +0000
Message-ID: <222731.c1488554702@nixpkgs.nixlore.dev>
In-Reply-To: <222731@nixpkgs.nixlore.dev>
References: <222731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222731#issuecomment-1488554702
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested building this without using nixbuild.net 10 times sequentially, and 2 of the 10 builds failed with the exact same error as reported in https://github.com/NixOS/nixpkgs/issues/213854 so I'm fairly sure it's a general nix build problem, pointing to the tests actually being flaky
