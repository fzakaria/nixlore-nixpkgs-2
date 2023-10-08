From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonraker: add useGpiod
Date: Sun, 08 Oct 2023 02:45:04 +0000
Message-ID: <237404.c1751900147@nixpkgs.nixlore.dev>
In-Reply-To: <237404@nixpkgs.nixlore.dev>
References: <237404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237404#issuecomment-1751900147
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this says that it's 1.5 or later: https://github.com/Arksine/moonraker/blob/9785387867605ce5962ea76262d840b9121553d4/moonraker/components/gpio.py#L133

I guess it can't handle v2, and we need to do this: https://github.com/NixOS/nixpkgs/blob/0cbdedb436366db9863df099a934306028ed21ca/pkgs/development/embedded/openocd/default.nix#L29

Will make another PR. Thank you for noticing!
