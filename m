From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sun, 01 Oct 2023 16:34:00 +0000
Message-ID: <199705.c1742132701@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1742132701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the use case? I could see it as a migration step, but the new group setup is already gated behind stateVersion, so I'm not sure what it'd accomplish.

Otherwise we might need more stateVersion checks in places where new groups are used which don't exist on old stateVersion systems which would be annoying.
