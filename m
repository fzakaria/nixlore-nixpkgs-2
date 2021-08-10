From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: make sure hydra builds zeroad-unwrapped
Date: Tue, 10 Aug 2021 07:40:13 +0000
Message-ID: <133289.c895803966@nixpkgs.nixlore.dev>
In-Reply-To: <133289@nixpkgs.nixlore.dev>
References: <133289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133289#issuecomment-895803966
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `dontRecurseIntoAttrs` feels a little cleaner to me, so I've changed it to that.
