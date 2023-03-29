From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Xfce updates
Date: Wed, 29 Mar 2023 13:28:34 +0000
Message-ID: <223671.c1488614623@nixpkgs.nixlore.dev>
In-Reply-To: <223671@nixpkgs.nixlore.dev>
References: <223671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223671#issuecomment-1488614623
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not bisect, probably https://github.com/Mic92/nixpkgs-review/pull/315 is the reason, passing `--extra-nixpkgs-config '{ allowBroken = false; }'` seems to work
