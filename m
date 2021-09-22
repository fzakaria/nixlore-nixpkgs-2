From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: init at 1.0.5
Date: Wed, 22 Sep 2021 22:05:04 +0000
Message-ID: <139018.c925363441@nixpkgs.nixlore.dev>
In-Reply-To: <139018@nixpkgs.nixlore.dev>
References: <139018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139018#issuecomment-925363441
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this line is causing aarch64-linux build to fail
https://github.com/aristocratos/btop/blob/v1.0.5/Makefile#L82
