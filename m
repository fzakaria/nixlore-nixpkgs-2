From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: provide path to UEFI firmware
Date: Fri, 08 Apr 2022 08:42:18 +0000
Message-ID: <167836.c1092607816@nixpkgs.nixlore.dev>
In-Reply-To: <167836@nixpkgs.nixlore.dev>
References: <167836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167836#issuecomment-1092607816
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I don't think writing a wrapper which sets `--extra-uefi-search-paths` is more maintainable (because the flag needs to be set conditionally only for the commands that expect it)

Why not ask upstream for an env var that can be set unconditionally? Better than us carrying and rebasing a patch indefinitely.
