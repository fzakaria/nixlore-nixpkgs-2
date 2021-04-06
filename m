From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.14.0 -> 1.15.1
Date: Tue, 06 Apr 2021 07:35:35 +0000
Message-ID: <118647.c813899052@nixpkgs.nixlore.dev>
In-Reply-To: <118647@nixpkgs.nixlore.dev>
References: <118647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118647#issuecomment-813899052
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The standalone `cli` utility has now been integrated, so that needs to be fixed too: [syncthing/syncthing#6566](https://github.com/syncthing/syncthing/issues/6566)

Does the `syncthing-cli` package need to be deprecated with a note saying to use `syncthing cli`? I might be wrong, but I'm guessing we can't split the cli part.

EDIT: if anyone knows exactly what to do, don't hesitate to open a better PR meanwhile.
