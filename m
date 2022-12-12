From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman, podman: switch to `netavark` network stack
Date: Mon, 12 Dec 2022 12:32:08 +0000
Message-ID: <199965.c1346418792@nixpkgs.nixlore.dev>
In-Reply-To: <199965@nixpkgs.nixlore.dev>
References: <199965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199965#issuecomment-1346418792
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After resetting podman and verifying that netavark is network backend by checking `podman system info`, everything looks good so far (DNS etc.).

Though I'm thinking that we could keep network backend configurable, few deployments of mine (and probably someone else's because plugins are configurable) are relying on CNI plugins which netavark does not support.
