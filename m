From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2022-01-13
Date: Fri, 11 Feb 2022 11:18:38 +0000
Message-ID: <154969.c1036100812@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969#issuecomment-1036100812
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a kitty problem. furo is broken in nixpkgs because it depends on webpack to build some critical files, which is itself broken.
