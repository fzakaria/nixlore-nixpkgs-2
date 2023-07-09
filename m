From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2023.1.2 -> 2023.1.4
Date: Sun, 09 Jul 2023 14:15:00 +0000
Message-ID: <239257.c1627727917@nixpkgs.nixlore.dev>
In-Reply-To: <239257@nixpkgs.nixlore.dev>
References: <239257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239257#issuecomment-1627727917
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Unfortunately not. My guess is that the plugins.json needs an update? My PR updated the IDEs mostly to the build number greater than `231.9161.40`, and the plugins.json seem to max at `231.9161.38`..

So I guess I need to update the plugins as well every time the IDEs are updated (and test with plugins)..
