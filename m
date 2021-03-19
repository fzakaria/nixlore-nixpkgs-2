From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio-filemanager: init at 0.9.10
Date: Fri, 19 Mar 2021 22:06:08 +0000
Message-ID: <116259.c803161257@nixpkgs.nixlore.dev>
In-Reply-To: <116259@nixpkgs.nixlore.dev>
References: <116259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116259#issuecomment-803161257
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> doesn't start on my pinephone but starts on my nixos pc

I don't get that at all: `if self._has_permission_for(self.DOWNLOAD_PERMISSION) and self.XDG_DOWNLOAD` should make sure that `self.XDG_DOWNLOAD` is not `None`. Would you mind investigating and filing an upstream issue?
Could it be an issue with mobile-nixos?
