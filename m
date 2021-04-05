From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 20:43:31 +0000
Message-ID: <115339.c813638203@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#issuecomment-813638203
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/nix/store/xysfjmprg2w4yln2jni2qs81f6gmrk0k-isabelle-2021/Isabelle2021/lib/Tools/getenv: line 81: exec: perl: not found`

Is that during `nix-build`, or...? I've got `perl` in `/run/current-system/sw/bin` (and in my tests it gets included even for a very barebones config), so I don't understand how it could trigger in your setup. (I do agree that we shouldn't rely on perl being in user's $PATH, just curious how you're testing to make this happen.)

As for the directory creation problem, it isn't something I've hit, either. I'd like to fix it though, is there anything unusual about your setup that could cause it? Are you using `home-manager` or something?
