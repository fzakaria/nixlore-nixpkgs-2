From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: fix cpu impurity
Date: Fri, 21 Oct 2022 09:55:33 +0000
Message-ID: <197046.c1286729258@nixpkgs.nixlore.dev>
In-Reply-To: <197046@nixpkgs.nixlore.dev>
References: <197046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197046#issuecomment-1286729258
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this fixes ncdu and we should probably merge this for now, IMO we need to fix this in zig somehow, e.g. by wrapping it or with a hook.
Otherwise we'll need to do this separately for every single zig application.
