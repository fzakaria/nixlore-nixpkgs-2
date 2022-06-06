From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgswitch: use buildGoModule
Date: Mon, 06 Jun 2022 12:55:19 +0000
Message-ID: <176244.c1147416065@nixpkgs.nixlore.dev>
In-Reply-To: <176244@nixpkgs.nixlore.dev>
References: <176244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176244#issuecomment-1147416065
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these tests use `user.HomeDir` other than `os.UserHomeDir`.
