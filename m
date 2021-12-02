From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 02 Dec 2021 13:15:53 +0000
Message-ID: <104457.c984618127@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-984618127
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

public-inbox build fails, can reproduce locally:
```
t/lei_mail_sync.t ............ ok
t/lei_overview.t ............. ok
t/lei_saved_search.t ......... ok
t/lei_store.t ................ ok
t/lei_to_mail.t .............. 1/? Use of uninitialized value in open at t/lei_to_mail.t line 263.
Bailout called.  Further testing stopped:  No such file or directory
FAILED--Further testing stopped: No such file or directory
make: *** [Makefile:1207: test_dynamic] Error 255
builder for '/nix/store/5562ymw46zbk6qvqpq6qknflna5jgkqp-perl5.34.0-public-inbox-1.7.0.drv' failed with exit code 2
```
