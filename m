From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/teams: add beam team
Date: Mon, 25 Jan 2021 16:01:32 +0000
Message-ID: <110623.c766919794@nixpkgs.nixlore.dev>
In-Reply-To: <110623@nixpkgs.nixlore.dev>
References: <110623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110623#issuecomment-766919794
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've force pushed the following updates:
- Change the BEAM team members list to those who have actively expressed interest
- Set `maintainers = lib.teams.beam.members` on a few more BEAM-related expressions
    - Notably, this additionally removes @tazjin from `pkgs/development/interpreters/elixir/generic-builder.nix`
    - I notice the `pgsql`, `webdriver`, and `hex` packages currently have @ericbmerritt as the sole maintainer.

1) Should we set `maintainers = lib.teams.beam.members` for `pgsql`, `webdriver`, and `hex` packages too?
1) Would you like to be included in the BEAM team, @tazjin?
1) Would you like to be included in the BEAM team, @ericbmerritt?
