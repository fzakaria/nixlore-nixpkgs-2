From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 20:45:34 +0000
Message-ID: <221108.c1496583968@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1496583968
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if a good solution is to add `allow-query` to the `bindZoneOptions` and have it default to `any`.

But then, would we also need to add all other options at this level, like `allow-update`, which would be bloaty...
