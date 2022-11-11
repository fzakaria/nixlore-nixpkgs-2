From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dendrite: Cleanup options, add global database option
Date: Fri, 11 Nov 2022 16:24:59 +0000
Message-ID: <195376.c1311916542@nixpkgs.nixlore.dev>
In-Reply-To: <195376@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376#issuecomment-1311916542
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I've had some trouble with `permission denied` errors when using the `loadCredential` option after switching to the `preStart` mechanism. Maybe related: https://github.com/systemd/systemd/issues/24291
