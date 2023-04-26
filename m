From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex on aarch64-linux: error: i686 Linux package set can only be used with the x86 family
Date: Wed, 26 Apr 2023 13:21:16 +0000
Message-ID: <187904.c1523413318@nixpkgs.nixlore.dev>
In-Reply-To: <187904@nixpkgs.nixlore.dev>
References: <187904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187904#issuecomment-1523413318
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated my nixpkgs to include #227510 and that fixed it for me - so I no longer need to use an overlay with the bugfix.
