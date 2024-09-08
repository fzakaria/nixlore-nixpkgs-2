From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 08 Sep 2024 08:52:32 +0000
Message-ID: <238386.c2336603882@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2336603882
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related
https://github.com/flatpak/flatpak/issues/4715 as reported by Guix dev

I think it would work if nixpkgs adds TZDIR to the env variables to unset in https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fl/flatpak/unset-env-vars.patch
