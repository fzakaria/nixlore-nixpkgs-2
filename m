From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: use python3
Date: Fri, 16 Oct 2020 06:42:33 +0000
Message-ID: <100503.c709847570@nixpkgs.nixlore.dev>
In-Reply-To: <100503@nixpkgs.nixlore.dev>
References: <100503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100503#issuecomment-709847570
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it looks like git-annex depends on bup, I had no idea. The failures are in some other package which depends on git-annex but I don't think have anything to do with bup. I'm more worried about the failure on aarch64.
