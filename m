From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.3.0 -> 0.4.1
Date: Thu, 05 Oct 2023 14:22:13 +0000
Message-ID: <257430.c1749011826@nixpkgs.nixlore.dev>
In-Reply-To: <257430@nixpkgs.nixlore.dev>
References: <257430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257430#issuecomment-1749011826
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a hash mismatch on the downloaded source when I try this:
> 
> ```
> ❯ nix-build -A feishin
> these 2 derivations will be built:
>   /nix/store/f2avlgxvai0aqn53gglxwx9zrp5bxxs6-Feishin-0.4.0-linux-x64.tar.xz.drv
>   /nix/store/s080fbrv6nplv9sz1c7219rdif3jg98l-feishin-0.4.0.drv
> building '/nix/store/f2avlgxvai0aqn53gglxwx9zrp5bxxs6-Feishin-0.4.0-linux-x64.tar.xz.drv'...
> 
> trying https://github.com/jeffvli/feishin/releases/download/v0.4.0/Feishin-0.4.0-linux-x64.tar.xz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> 100 68.4M  100 68.4M    0     0  8223k      0  0:00:08  0:00:08 --:--:-- 9129k
> error: hash mismatch in fixed-output derivation '/nix/store/f2avlgxvai0aqn53gglxwx9zrp5bxxs6-Feishin-0.4.0-linux-x64.tar.xz.drv':
>          specified: sha256-KA40AJ55s2HQLCJvS7ZRJcAjlCuELRm5DRcRVJles8s=
>             got:    sha256-2S2/UA9tU3wAtOwR8P82rU/wkI4neGOgAaGrEi5NstU=
> error: 1 dependencies of derivation '/nix/store/s080fbrv6nplv9sz1c7219rdif3jg98l-feishin-0.4.0.drv' failed to build
> ```
> 
> Is this just something weird with my environment, or maybe did feishin's 0.4.0 tag change since you created the PR?

Yeah seems to have changed. I meant to update it before i left for conference. Ultimately I'd love for the bot to come through and update tags for us :joy:
