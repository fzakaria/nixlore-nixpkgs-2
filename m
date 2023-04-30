From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.8 -> 4.6.2
Date: Sun, 30 Apr 2023 18:38:02 +0000
Message-ID: <228951.c1529111366@nixpkgs.nixlore.dev>
In-Reply-To: <228951@nixpkgs.nixlore.dev>
References: <228951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228951#issuecomment-1529111366
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably incorporate the changes from https://github.com/NixOS/nixpkgs/pull/225326, and maybe patch out the RON conversion for now? It seems to still read JSON/TOML configuration, we just need it to stop writing RON files back out.
