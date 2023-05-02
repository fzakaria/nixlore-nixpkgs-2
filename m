From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 02 May 2023 20:49:50 +0000
Message-ID: <216245.c1532131474@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1532131474
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenz currently waiting for someone to notice that https://github.com/boltgolt/howdy/issues/768 exists, and hopefully get a fix. It's very annoying, especially because sometimes howdy fails to auth (due to too much light or something), and it just freezes swaylock. And I have to kill my entire session because killing only swaylock blocks any input/output from my compositor.

I'd look into the issue myself, but I don't know anything about pam modules.
