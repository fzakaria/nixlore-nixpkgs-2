From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datadog-agent: 7.38.1 -> 7.45.1
Date: Mon, 17 Jul 2023 14:38:30 +0000
Message-ID: <242116.c1638284954@nixpkgs.nixlore.dev>
In-Reply-To: <242116@nixpkgs.nixlore.dev>
References: <242116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242116#issuecomment-1638284954
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just added a separate config for the datadog process agent in the nixos module as well. It was hard-coded, and it should likely be configurable as well (for situations like this).
