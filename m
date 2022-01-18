From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.25.2.5319-c43dc0277 -> 1.25.3.5409-f11334058
Date: Tue, 18 Jan 2022 17:11:43 +0000
Message-ID: <154756.r855734841@nixpkgs.nixlore.dev>
In-Reply-To: <154756@nixpkgs.nixlore.dev>
References: <154756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154756#pullrequestreview-855734841
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Take a look at my commment regarding the hash format.
Imo it would be nicer to use
```nix
sha256 = "...";
```
or
```nix
hash = "sha256-...";
```
instead of using sha256 twice within a line.
Still: technically it works!
