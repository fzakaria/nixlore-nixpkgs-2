From: "boogewooge" <boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dendrite: change database defaults
Date: Mon, 16 May 2022 14:16:34 +0000
Message-ID: <173131.c1127733259@nixpkgs.nixlore.dev>
In-Reply-To: <173131@nixpkgs.nixlore.dev>
References: <173131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173131#issuecomment-1127733259
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. So, should I add the defaults back in conditioned on `versionOlder config.system.stateVersion "22.05"` at each of the options individually? Or is there a cleaner way to this?
