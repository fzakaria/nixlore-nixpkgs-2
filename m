From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 770 line incomprehensible error message
Date: Fri, 24 Feb 2023 09:50:21 +0000
Message-ID: <239351.c1604177668@nixpkgs.nixlore.dev>
In-Reply-To: <239351@nixpkgs.nixlore.dev>
References: <239351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239351#issuecomment-1604177668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to apply for the award for the worst error message with this one.

``Infinite recursion at undefined position`` is still better

> I used `--system i686-linux`, so that is not supported?

Seems like it for pure musl stdenv.

---

IMO this can be closed. There is nothing nix can do here except compacting the trace output. Everything else need to be done in nixpkgs.
