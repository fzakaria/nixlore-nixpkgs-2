From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.Libsystem: add missing modulemaps
Date: Sat, 13 Aug 2022 23:00:27 +0000
Message-ID: <186251.c1214242767@nixpkgs.nixlore.dev>
In-Reply-To: <186251@nixpkgs.nixlore.dev>
References: <186251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186251#issuecomment-1214242767
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, so we should be changing a couple of derivations here so that the headers are together with their respective libraries, but it doesn't seem to cause any issues so far. Let's merge this as is, and fix up the headers and modulemaps being in the wrong derivation later.
