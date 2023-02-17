From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow ExecStartPre additions
Date: Fri, 17 Feb 2023 12:37:09 +0000
Message-ID: <215407.c1434582536@nixpkgs.nixlore.dev>
In-Reply-To: <215407@nixpkgs.nixlore.dev>
References: <215407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215407#issuecomment-1434582536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think adding an option like `services.onlyoffice.settings` that uses `pkgs.formats.json` to add things to `/run/onlyoffice/config/default.json` would make more sense.

Good idea for another PR.

---

As this should break nothing, we can merge it but with settings we need to be a bit careful, onlyoffice can be very particular about things.
