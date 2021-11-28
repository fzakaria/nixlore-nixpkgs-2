From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Sun, 28 Nov 2021 20:49:59 +0000
Message-ID: <147015.c981149675@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-981149675
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NorfairKing did you want to go ahead and modify the httpd module to add mod_itk support in the mpm option?

I just had a look at it but I'm afraid that my knowledge of this ecosystem isn't good enough to do this correctly.
`mod_itk` isn't named `mpm_something` so we can't just fit it into the `cfg.mpm` type as-is.
I would appreciate if you could fit it in the way you had in mind.
