From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.withings-api: init at 2.4.0
Date: Sun, 16 Oct 2022 19:27:25 +0000
Message-ID: <196312.r1143329050@nixpkgs.nixlore.dev>
In-Reply-To: <196312@nixpkgs.nixlore.dev>
References: <196312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196312#pullrequestreview-1143329050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Please move the home-assistant changes into a separate commit. Check the `git log` for `component-packages.nix` for ideas how to name it.
- Also use `pkgs/servers/home-assistant/parse_requirements.py` to update the components list, don't do it by hand, because you missed something. 😉
