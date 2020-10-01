From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnadd: init at 1.0.0
Date: Thu, 01 Oct 2020 16:44:43 +0000
Message-ID: <99248.r500533030@nixpkgs.nixlore.dev>
In-Reply-To: <99248@nixpkgs.nixlore.dev>
References: <99248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99248#pullrequestreview-500533030
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems that this uses `nixos-rebuild` as the entry point, which is only available on nixos. Should it be called `nixosadd`?
