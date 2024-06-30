From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Sun, 30 Jun 2024 01:57:28 +0000
Message-ID: <137168.c2198403369@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-2198403369
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whenever a service needs i.e. postgres, they set `services.postgres.enable = true`. Couldn't we make it so that, initially, the posgres module only exists as a stub `.enable` option which, upon enablement, imports the actual postgres module?

I totally thought so. Let's talk about it in a few days.
