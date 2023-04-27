From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 27 Apr 2023 18:03:16 +0000
Message-ID: <187507.c1526111243@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1526111243
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the fix:
https://github.com/NixOS/nixpkgs/pull/228571

I have been using this module since gamescope first was released to the public, so I have tested it extensively, but not with the session disabled which is how I overlooked it. Also, I've waited for an approval for over 6 months and we've had several review rounds already. In any case, this should resolve things.
