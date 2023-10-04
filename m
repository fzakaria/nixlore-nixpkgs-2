From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_24: build from source
Date: Wed, 04 Oct 2023 20:37:12 +0000
Message-ID: <258871.c1747603329@nixpkgs.nixlore.dev>
In-Reply-To: <258871@nixpkgs.nixlore.dev>
References: <258871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258871#issuecomment-1747603329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Electron 24 goes EOL in 6 days.

Sadly those EOL cycles are not followed by downstream applications like bitwarden https://github.com/bitwarden/clients/blob/master/package.json#L91 . I tried creating a feature request to maybe draw some attention to this https://community.bitwarden.com/t/track-electron-releases-more-closely/58793

> I assume we want to remove it once Electron 27 has been released

Not really and just updating it under an applications toes just because it recently got EOL is also not a good option.
