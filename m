From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Wed, 03 Apr 2024 12:00:08 +0000
Message-ID: <246835.c2034387426@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-2034387426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. You are setting ``hostKeys = [ "/crypto_keyfile.bin" ];``, right? You need to do ``hostKeys = [ /crypto_keyfile.bin ];``
