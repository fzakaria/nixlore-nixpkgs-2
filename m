From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: Add zfs to wrapper if enabled
Date: Fri, 25 Mar 2022 03:21:00 +0000
Message-ID: <165725.c1078615006@nixpkgs.nixlore.dev>
In-Reply-To: <165725@nixpkgs.nixlore.dev>
References: <165725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165725#issuecomment-1078615006
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This shouldn't be an issue if it is included in the wrapper via `extraPackages` in the module?

Oh, I did not notice that `virtualisation.podman.package` is already a wrapper.
