From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi does not build
Date: Sat, 04 Mar 2023 22:45:09 +0000
Message-ID: <219578.c1454911048@nixpkgs.nixlore.dev>
In-Reply-To: <219578@nixpkgs.nixlore.dev>
References: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578#issuecomment-1454911048
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually downloaded the file from the website, filling the form and all, then from my Downloads folder, ran `nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz` does that add it to the store? 
You can see in the log it gave this output

:~/Downloads] % nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz path is '/nix/store/20kyvmkc9shd673fxy1rgddjg04fqv4n-Install_NDI_SDK_v5_Linux.tar.gz' 0lsiw523sqr6ydwxnikyijayfi55q5mzvh1zi216swvj5kfbxl00

Would be better to have the derivation pull the file for the user to keep things declarative.
