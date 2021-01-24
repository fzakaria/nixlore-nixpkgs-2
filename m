From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage deletes base image's /bin directory
Date: Sun, 24 Jan 2021 13:55:00 +0000
Message-ID: <110696.c766352010@nixpkgs.nixlore.dev>
In-Reply-To: <110696@nixpkgs.nixlore.dev>
References: <110696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110696#issuecomment-766352010
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transferred to the right repo.

I think that the original /bin files are still being pulled and shadowed by the nix layers.
