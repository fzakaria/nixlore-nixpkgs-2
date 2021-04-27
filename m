From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipewire: 0.3.25 -> 0.3.26
Date: Tue, 27 Apr 2021 15:17:44 +0000
Message-ID: <120833.c827691589@nixpkgs.nixlore.dev>
In-Reply-To: <120833@nixpkgs.nixlore.dev>
References: <120833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120833#issuecomment-827691589
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarifying the concern: Suppose upstream edits a config file (not adding a new file, just editing an existing one). Ideally, tests would fail if someone updates pipewire manually (without the update script) and forgets to copy the new files to the NixOS module.
