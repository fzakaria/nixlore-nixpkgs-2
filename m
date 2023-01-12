From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.9.16 -> 0.9.17
Date: Thu, 12 Jan 2023 17:00:29 +0000
Message-ID: <210365.r1246044496@nixpkgs.nixlore.dev>
In-Reply-To: <210365@nixpkgs.nixlore.dev>
References: <210365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210365#pullrequestreview-1246044496
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Maybe you can add something like this:
`, mprisSupport ? stdenv.isLinux, playerctl ? null`
and add the correspondent optional in buildInput and mesonFlags, like the mpdSupport.
