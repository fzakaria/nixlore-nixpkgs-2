From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.31 -> 1.32
Date: Tue, 18 Jul 2023 22:01:10 +0000
Message-ID: <243095.c1641049899@nixpkgs.nixlore.dev>
In-Reply-To: <243095@nixpkgs.nixlore.dev>
References: <243095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243095#issuecomment-1641049899
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi thanks a lot for noticing and reporting this regression! :)
And sorry for my delayed response...

I just tested this by cherry-picking this commit/PR on top of nixos-unstable and could quickly reproduce this with extremely few rebuilds. It worked again after cherry-picking https://github.com/NixOS/nixpkgs/pull/243976 (already merged) as that new release contains your linked commit so it should be fine again :)
