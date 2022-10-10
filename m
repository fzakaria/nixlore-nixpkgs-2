From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: Make daemon.conf structured
Date: Mon, 10 Oct 2022 18:44:50 +0000
Message-ID: <195341.c1273688131@nixpkgs.nixlore.dev>
In-Reply-To: <195341@nixpkgs.nixlore.dev>
References: <195341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195341#issuecomment-1273688131
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we maybe use toml writer for this?

Let's keep it simple for now. Appending our stuff to the end with the generator might not compose as well.
