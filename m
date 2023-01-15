From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: init
Date: Sun, 15 Jan 2023 04:29:58 +0000
Message-ID: <210790.r1249115932@nixpkgs.nixlore.dev>
In-Reply-To: <210790@nixpkgs.nixlore.dev>
References: <210790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210790#pullrequestreview-1249115932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should keep this in the gitea module for now. The two programs are still almost identical right now and most of the code would be duplicated.

You can use forgejo by changing ``services.gitea.package`` to the forgejo package and since  ``services.gitea.settings`` is freeform any new setting can be added.
