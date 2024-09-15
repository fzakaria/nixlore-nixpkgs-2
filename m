From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Muse Sounds Manager
Date: Sun, 15 Sep 2024 23:05:31 +0000
Message-ID: <216432.c2351824855@nixpkgs.nixlore.dev>
In-Reply-To: <216432@nixpkgs.nixlore.dev>
References: <216432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216432#issuecomment-2351824855
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If MuseScore becomes unreliable after using `muse-sounds-manager` (which is not the case for me), the solution is to delete `~/.local/share/MuseSampler/` (NB: `MuseSampler`, not `MuseScore`). If you want to restore it back, just launch `muse-sounds-manager` again, it will immediately recreate it (and print `|INFO|Muse.Common.Interop.ServiceCore|Installing MuseSampler` to the console).
