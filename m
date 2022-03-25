From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: Add zfs to wrapper if enabled
Date: Fri, 25 Mar 2022 03:20:15 +0000
Message-ID: <165725.c1078614668@nixpkgs.nixlore.dev>
In-Reply-To: <165725@nixpkgs.nixlore.dev>
References: <165725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165725#issuecomment-1078614668
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But still, `zfs` also has to be added here because podman is daemonless.

This shouldn't be an issue if it is included in the wrapper via `extraPackages` in the module?
