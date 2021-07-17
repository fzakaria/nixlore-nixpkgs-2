From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: remove ? null from inputs
Date: Sat, 17 Jul 2021 20:23:26 +0000
Message-ID: <130477.c881955361@nixpkgs.nixlore.dev>
In-Reply-To: <130477@nixpkgs.nixlore.dev>
References: <130477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130477#issuecomment-881955361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why remove the assertion? Otherwise LGTM.

Those packages can only ever be null if you explicitly override them to null which is an anti pattern.
