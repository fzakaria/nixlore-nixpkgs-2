From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: 1.8.9 -> 1.9.2
Date: Wed, 21 Sep 2022 19:01:16 +0000
Message-ID: <192118.c1254108152@nixpkgs.nixlore.dev>
In-Reply-To: <192118@nixpkgs.nixlore.dev>
References: <192118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192118#issuecomment-1254108152
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked issue is about the fact that wrapped executables have a different name.
Rare, as a new feature, creates a new instance of itself when launching a game. In order to communicate with the new instance (for example, to know when it's closed), the app uses its name (`"rare_{self.app_name}"`), which is changed due to the issue.
(I linked the wrong line (`app_name` refers to the game, whoops), updated the main comment.)
