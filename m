From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Fri, 03 Sep 2021 00:59:17 +0000
Message-ID: <136214.c912169644@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-912169644
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running all tests in `test_sync_command.py` passes, broadening that to all tests in `functional/s3` repros the failure. Wondering now if it's some previous test not doing proper teardown.
