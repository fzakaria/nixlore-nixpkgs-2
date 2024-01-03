From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Wed, 03 Jan 2024 06:27:30 +0000
Message-ID: <259122.c1874902538@nixpkgs.nixlore.dev>
In-Reply-To: <259122@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#issuecomment-1874902538
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe Scrumplex's suggestion was already applied, though perhaps you mean removing `shellWrapper` and always adding `makeWrapper`. I think it would be fine to do so, the performance impact is minimal and it would clean up the wrapper.

This is what I originally had done in the first PR. It was rejected, and therefore I won't be correcting it as this iteration has already been revised under the guidance of the package maintainers to match their expectations and preferences.
