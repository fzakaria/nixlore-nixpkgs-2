From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Mon, 20 Dec 2021 10:53:11 +0000
Message-ID: <151357.c997813555@nixpkgs.nixlore.dev>
In-Reply-To: <151357@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#issuecomment-997813555
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares 
> You might have something like boot.binfmt.emulatedSystems = [ "aarch64-linux" ]; in your config masking the mismatch.

This is definitely the issue. So much for purity!
