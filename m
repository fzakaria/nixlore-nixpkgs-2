From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: inherit upstream's build flags
Date: Sun, 06 Feb 2022 13:36:24 +0000
Message-ID: <158270.c1030834027@nixpkgs.nixlore.dev>
In-Reply-To: <158270@nixpkgs.nixlore.dev>
References: <158270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158270#issuecomment-1030834027
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuelgrf is `enable_nacl_nonsfi` the only problem (I haven't checked it yet)? If so it would be good if you (or I) could open a dedicated PR with just that change to quickly fix the build (that should happen ASAP if we don't revert the update). This PR proposes a more involved changes that'll likely require more time to get right.
