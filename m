From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Fri, 18 Nov 2022 18:43:26 +0000
Message-ID: <199869.c1320399554@nixpkgs.nixlore.dev>
In-Reply-To: <199869@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#issuecomment-1320399554
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabled option?
```
  services.mastodon.automaticMigrations = true;
```



> Thanks so much! I kinda expected this to work automatically via systemd depends or something

This bug fixed in https://github.com/NixOS/nixpkgs/pull/197893
I don't know why your service `mastodon-init-db` didn't start automatically.
