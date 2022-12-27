From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/version: Only warn about unset stateVersion if used (lite)
Date: Tue, 27 Dec 2022 16:00:58 +0000
Message-ID: <207958.c1366009539@nixpkgs.nixlore.dev>
In-Reply-To: <207958@nixpkgs.nixlore.dev>
References: <207958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207958#issuecomment-1366009539
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about dropping the default altogether?

The default default or the macOS one? The macOS linux builder one seems valuable enough because it adds a bit of explanation.

I'm ok with removing the `default` from `misc/version.nix`, but that's a separate change and a separate discussion.
