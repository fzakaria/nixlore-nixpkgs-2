From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Communication error with the JACK server
Date: Sun, 16 Apr 2023 21:21:29 +0000
Message-ID: <220890.c1510490891@nixpkgs.nixlore.dev>
In-Reply-To: <220890@nixpkgs.nixlore.dev>
References: <220890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220890#issuecomment-1510490891
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read your first comment too quickly

https://github.com/NixOS/nixpkgs/issues/220890#issuecomment-1501346481

That is **not** the same issue, it looks like yours fails to load `libjack.so`. Have you enabled the [`services.pipewire.jack` option](https://search.nixos.org/options?channel=22.11&show=services.pipewire.jack.enable&from=0&size=50&sort=relevance&type=packages&query=pipewire)?
