From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-plymouth: init at unstable-2022-12-10
Date: Sun, 21 May 2023 22:26:57 +0000
Message-ID: <232651.c1556310761@nixpkgs.nixlore.dev>
In-Reply-To: <232651@nixpkgs.nixlore.dev>
References: <232651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232651#issuecomment-1556310761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that worked like it should. The warnings from ofborg on darwin are expected because meta.platforms is set to linux only which makes sense for plymouth as it only supports linux.
