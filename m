From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cameractrls
Date: Sun, 28 Jul 2024 13:34:40 +0000
Message-ID: <230167.c2254521567@nixpkgs.nixlore.dev>
In-Reply-To: <230167@nixpkgs.nixlore.dev>
References: <230167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230167#issuecomment-2254521567
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I executed `nix build github:Aleksanaa/nixpkgs/cameractrls#cameractrls-gtk4` and then nothing happened... I can also not find cameractrls

Check your current directory, there's a `result` symlink to store, and the executable is in `result/bin`
