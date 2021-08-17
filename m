From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprettify: init at 0.3.7
Date: Tue, 17 Aug 2021 14:07:44 +0000
Message-ID: <134423.c900330324@nixpkgs.nixlore.dev>
In-Reply-To: <134423@nixpkgs.nixlore.dev>
References: <134423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134423#issuecomment-900330324
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes tests on linux for me
> 
> ```nix
>   preConfigure = ''
>     patchShebangs fprettify.py
>   '';
> ```

I tried that: Great, it also fixes it for me.
