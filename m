From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMware guest additions support for aarch64
Date: Wed, 12 Oct 2022 11:40:34 +0000
Message-ID: <147650.c1276021666@nixpkgs.nixlore.dev>
In-Reply-To: <147650@nixpkgs.nixlore.dev>
References: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650#issuecomment-1276021666
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem to work for me:

/etc/nixos/configuration.nix:
![image](https://user-images.githubusercontent.com/723199/195333294-5453b4b8-d5ef-4d47-97f9-3f64fdb55afe.png)

![image](https://user-images.githubusercontent.com/723199/195333198-7dec90a3-cb59-4fbd-a9de-0ab6e9788ffb.png)

Rebuild:
![image](https://user-images.githubusercontent.com/723199/195333426-43bedba4-0e51-4dca-a90c-4522149c25bf.png)


Assertion is in vmware.nix:

![image](https://user-images.githubusercontent.com/723199/195333545-a574d6f0-fd05-464f-8326-476865a8e046.png)

(Sorry for screenshots, but copy/paste does not work yet ... as it requires the vmware guest tools ... )
