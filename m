From: "jhgarner" <jhgarner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Mon, 02 Nov 2020 18:01:32 +0000
Message-ID: <99019.c720633173@nixpkgs.nixlore.dev>
In-Reply-To: <99019@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#issuecomment-720633173
X-GitHub-Login: jhgarner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone who currently uses a bit of a hack to accomplish this, I'm excited to see this get merged! I was wondering what the benefits were to the passthru solution vs having the executable option. It seems like the passthru option suffers from being non-discoverable since it would never show up when searching through available options on the Redshift module. Would the lack of discoverability be a big benefit for just using the executable option?
