From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Sat, 29 Jul 2023 14:07:16 +0000
Message-ID: <224822.c1656738864@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1656738864
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact: `vim` does use `-D_FORTIFY_SOURCE=1` because anything above breaks it (without any plans to fix it): https://github.com/vim/vim/issues/5581

With more widespread `-D_FORTIFY_SOURCE=3` we'll probably see a small amount of projects backing to `-D_FORTIFY_SOURCE=2` as well.
