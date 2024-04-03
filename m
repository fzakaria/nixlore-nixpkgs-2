From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Wed, 03 Apr 2024 13:12:43 +0000
Message-ID: <246835.c2034573195@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-2034573195
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

Like stated in my initial post, I did not set anything. The installer of 23.05 did;
```
  boot.initrd.secrets = {
    "/crypto_keyfile.bin" = null;
  };
 ```
So can this be changed, or can this only be fixed by a clean reinstall with an updated installer?
