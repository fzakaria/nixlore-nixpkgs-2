From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Tue, 05 Sep 2023 12:10:14 +0000
Message-ID: <93452.c1706502977@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-1706502977
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the people finding this: I had to add 
~~~
boot.kernelModules = [ "btintel" ];
~~~
to make it work.
