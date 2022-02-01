From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Tue, 01 Feb 2022 22:03:43 +0000
Message-ID: <153091.c1027330899@nixpkgs.nixlore.dev>
In-Reply-To: <153091@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#issuecomment-1027330899
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a working GBM backend in `eglinfo` with this fix?
> 
> I have a very similar patch applied locally for what seems to be the same issue (adding mesa.drivers to extraPackages), and things mostly seem to work but I get:
> 
> ```
> GBM platform:
> eglinfo: eglInitialize failed
> ```

I'll check out `eglinfo` and see if I can get that working.
