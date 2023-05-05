From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Fri, 05 May 2023 21:40:00 +0000
Message-ID: <230196.c1536809370@nixpkgs.nixlore.dev>
In-Reply-To: <230196@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#issuecomment-1536809370
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's the only problem, why not just fix the jq script to use `unique_by(.id)`?

I tried to modify the `jq` script without success though indeed perhaps it's possible. The suggested solution is also much more readable in my opinion, and more robust.
