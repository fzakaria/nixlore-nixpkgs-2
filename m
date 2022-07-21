From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Thu, 21 Jul 2022 01:39:54 +0000
Message-ID: <182149.r1045836920@nixpkgs.nixlore.dev>
In-Reply-To: <182149@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#pullrequestreview-1045836920
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, except for one change to the writer used for the stop script. Lastly, do you mind changing the commit message to drop the `.nix` suffix (i.e. `nixos/minecraft-server: fix crashing on shutdown`)?

(Also, I didn't see you mention crashing upon stopping of the service, is this the most obvious symptom that this irregular stopping process causes + this PR fixes?)

Thanks for all your patience + answering my questions, I greatly appreciate it.
