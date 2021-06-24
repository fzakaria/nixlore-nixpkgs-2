From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer works on NixOS after nemestice update
Date: Thu, 24 Jun 2021 22:08:15 +0000
Message-ID: <128021.c867985083@nixpkgs.nixlore.dev>
In-Reply-To: <128021@nixpkgs.nixlore.dev>
References: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021#issuecomment-867985083
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@p-h Those dirs are old for me though:

```
$ ls -l ~/.local/share/Steam/userdata/*/config/shaderhitcache/nix/store        

drwxr-xr-x 3 niklas users 3 Dec 29 01:42 90x38s26s6n5aq314iy0q8xh8bhwjmwf-mesa-20.1.7-drivers
drwxr-xr-x 4 niklas users 4 Mar 10 01:03 s4szd8c4dhy4bx9f0s9chlamcpdkx8cf-mesa-20.1.10-driver
```

Note `Dec 29` and `Mar 10`. Also, one folder for each mesa version. (Note I use NVIDIA currently, having an Optimus setup with both Intel and NVIDIA.)
