From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 03 Jul 2023 07:13:58 +0000
Message-ID: <225513.c1617505302@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1617505302
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem seems to be that it doesn't find fonts.

The stacktrace seems related to Wayland. I don't have a Wayland system at hand to test with, what system are you using?

Are you able to verify the `FONTCONFIG_FILE` fix by overriding the `makeWrapperArgs` to add it?
