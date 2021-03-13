From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: attempt to fix flatpak-spawn --clear-env
Date: Sat, 13 Mar 2021 18:56:45 +0000
Message-ID: <116236.c798767495@nixpkgs.nixlore.dev>
In-Reply-To: <116236@nixpkgs.nixlore.dev>
References: <116236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116236#issuecomment-798767495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked `flatpak run --command=flatpak-spawn com.github.Eloston.UngoogledChromium --sandbox echo 123` in a NixOS VM and this patch seems to fix that for me (can reproduce the issue by running the command without this patch).
