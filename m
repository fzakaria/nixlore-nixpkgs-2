From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev-worker nvidia process failing on unstable
Date: Wed, 26 Jun 2024 16:52:44 +0000
Message-ID: <232286.c2192198123@nixpkgs.nixlore.dev>
In-Reply-To: <232286@nixpkgs.nixlore.dev>
References: <232286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232286#issuecomment-2192198123
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my config is in my profile, but doesnt the nvidiagpu module not automatically block the amdugpu module? I thoguht i remembered something like that when looking at it

should I put this in? but i thought that those only affects actual gpus and not the onboard
```
  boot.blacklistedKernelModules = [
    "amdgpu"
  ];
```
![neofetch](https://github.com/NixOS/nixpkgs/assets/25060097/8f206959-5961-429c-8516-edaacaad09af)
