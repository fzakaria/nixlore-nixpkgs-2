From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 1.9.3 -> 2.0.1
Date: Sat, 20 Jun 2020 05:25:19 +0000
Message-ID: <91138.c646944023@nixpkgs.nixlore.dev>
In-Reply-To: <91138@nixpkgs.nixlore.dev>
References: <91138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91138#issuecomment-646944023
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce this outside the test, seems like an issue with the test environment and not podman, etc.

We might want to merge the [`containers.conf`](https://github.com/NixOS/nixpkgs/pull/87792) and [automatic `subuid`/`subgid`](https://github.com/NixOS/nixpkgs/pull/86278) PRs with this, the major version bump seems like a good time to have user config changes.
