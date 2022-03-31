From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Thu, 31 Mar 2022 15:55:47 +0000
Message-ID: <166502.c1084779351@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#issuecomment-1084779351
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solution has the advantage that the same is done for non-flake systems. Also, when the rebuild fails for whatever other reason (out of disk space on localhost comes to my mind), it still might be useful to continue. So I'm not against this solution.
