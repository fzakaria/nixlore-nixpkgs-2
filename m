From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 17 Mar 2021 16:47:10 +0000
Message-ID: <115435.c801240446@nixpkgs.nixlore.dev>
In-Reply-To: <115435@nixpkgs.nixlore.dev>
References: <115435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115435#issuecomment-801240446
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (x86_64-)darwin is suffering from a mass regression due to [python38Packages.lxml](https://hydra.nixos.org/build/138859711)

Got a potential fix over on the apple-silicon branch. Not worked on/with x86 yet, so also did not test it on x86. If I understand it correctly MacOSX-SDK has to be replaced with just sdk, but I'm not sure. 

https://github.com/Kloenk/nixpkgs/commit/d14cd7b237fc878f9fab44506291b26e11b1765e
