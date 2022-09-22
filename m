From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 22 Sep 2022 11:45:07 +0000
Message-ID: <192285.c1254908753@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1254908753
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a bit unfortunate that their mix.exs still specifies "pleroma" and they don't properly update the version attribute either. mixRelease requires the pname and version to match what's in the mix.exs. Would be nice if we could find a way around that. The latest upstream release is tagged as stable-202209.

I could adjust `mix.exs` automatically to correspond to the tagged version number. I tried that successfully for 3.2.0.
