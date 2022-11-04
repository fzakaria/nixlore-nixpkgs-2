From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Fri, 04 Nov 2022 02:24:15 +0000
Message-ID: <199442.c1302876663@nixpkgs.nixlore.dev>
In-Reply-To: <199442@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#issuecomment-1302876663
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact: For testing this I started emanote in the nixpkgs root, because that‘s where I had the build result. And that actually proved quite useful and I could read the nixpkgs docs via the emanote webserver.

Anyway, @srid I am a bet weary about the tailwindcss overrides. I have just copied them, but do you maybe have a bit of documentation for why those are needed. I looked for that in the tailwind README on hackage. I don‘t like the idea, that this is bespoke knowledge only present in your flake and nixpkgs.

Besides that I haven‘t done anything about M1, yet.
