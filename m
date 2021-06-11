From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.websockets: 8.1 -> 9.1
Date: Fri, 11 Jun 2021 09:18:32 +0000
Message-ID: <123283.c859425022@nixpkgs.nixlore.dev>
In-Reply-To: <123283@nixpkgs.nixlore.dev>
References: <123283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123283#issuecomment-859425022
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `python3Packages.systembridge`: no clear why there is a failure (ERROR: Could not find a version that satisfies the requirement websockets>=9.0.2 (from systembridge))
- `python3Packages.simplisafe-python`: https://github.com/NixOS/nixpkgs/pull/125445/commits/a373431cd7d0d933cf357708c1ae44e0857e8110
- `python38Packages.hbmqtt`: unmaintained (-> `amqtt` is a maintained drop-in replacement) 

I will merge this and deal with the remaining issues later.
