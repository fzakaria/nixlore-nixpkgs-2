From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Mon, 06 Jun 2022 07:27:58 +0000
Message-ID: <176139.c1147137543@nixpkgs.nixlore.dev>
In-Reply-To: <176139@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#issuecomment-1147137543
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like fine changes. The main concern would be the version number going backwards, which wouldn't work so well for people using `nix-env --upgrade`. But we break the non-monotonic versioning reasonably often anyway and I have not heard much complaints about that so should be OK.
