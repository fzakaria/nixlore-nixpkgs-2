From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/firefox: fixed link to Mozilla's documentation
Date: Wed, 15 Feb 2023 12:29:29 +0000
Message-ID: <216471.c1431294711@nixpkgs.nixlore.dev>
In-Reply-To: <216471@nixpkgs.nixlore.dev>
References: <216471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216471#issuecomment-1431294711
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `nixos-22.11` branch is maintained automatically, we don't use it to merge fixes directly. fixes should go into `release-22.11` instead, and from there they'll end up in `nixos-22.11` after they've been tested by our CI systems. just changing your base branch should be enough :)
