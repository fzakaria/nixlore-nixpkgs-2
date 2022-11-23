From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: losing network after "big" nixos-rebuild switch
Date: Wed, 23 Nov 2022 09:10:29 +0000
Message-ID: <198267.c1324745166@nixpkgs.nixlore.dev>
In-Reply-To: <198267@nixpkgs.nixlore.dev>
References: <198267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198267#issuecomment-1324745166
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next time this happens, try https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1324378856, as it should narrow down the issue compared to the `sudo systemctl restart network-setup` workaround mentioned in the original post.
