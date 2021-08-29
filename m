From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 14:45:46 +0000
Message-ID: <136095.c907803930@nixpkgs.nixlore.dev>
In-Reply-To: <136095@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#issuecomment-907803930
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks way better. Guess I was too focused at using the provided build scripts which made the whole file janky.
but I don't think that a custom reproc is really necessary. iirc, it's just reproc with meson build files.

not sure if it'd break the meson build. although It would require a custom patch https://github.com/lite-xl/lite-xl/commit/973acb787aacb0164b2f4ae6fe335d250ba80a7b. I'd actually like to use your version, tbh.

Should we go with the custom reproc or the patchset + Nixpkgs reproc?

@OPNA2608
