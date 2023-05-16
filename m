From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduinoOTA: init at 1.4.1
Date: Tue, 16 May 2023 12:47:21 +0000
Message-ID: <232055.r1428499622@nixpkgs.nixlore.dev>
In-Reply-To: <232055@nixpkgs.nixlore.dev>
References: <232055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232055#pullrequestreview-1428499622
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application is missing the version string you might have todo something like [this](https://github.com/Janik-Haag/nixpkgs/blob/b475406db789413f7063b66c29ca31f3e8e74f4a/pkgs/servers/osmocom/libasn1c/default.nix#L21)
```
[nix-shell:~/.cache/nixpkgs-review/pr-232055]$ arduinoOTA -v

[nix-shell:~/.cache/nixpkgs-review/pr-232055]$ arduinoOTA --version
arduinoOTA Version: 0.0.0-git Commit:  Date:
```
