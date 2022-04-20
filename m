From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Wed, 20 Apr 2022 19:28:54 +0000
Message-ID: <169475.c1104376566@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-1104376566
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that while this "fixes" the usage of `.override`, `.overrideAttrs` would I think still not function.
