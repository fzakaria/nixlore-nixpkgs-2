From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.8 -> 2.4.0
Date: Tue, 22 Dec 2020 00:48:29 +0000
Message-ID: <106597.c749275948@nixpkgs.nixlore.dev>
In-Reply-To: <106597@nixpkgs.nixlore.dev>
References: <106597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106597#issuecomment-749275948
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and running in production.

Remember to read the release notes and run 

```
php ${package}/bin/console wallabag:generate-hashed-urls --no-interaction --env=prod
```

after you're done.
