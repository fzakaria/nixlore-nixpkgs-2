From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: 2022.1.14-trento-4 -> 2022.2.14-trento
Date: Tue, 18 Jan 2022 00:57:32 +0000
Message-ID: <155130.c1014981854@nixpkgs.nixlore.dev>
In-Reply-To: <155130@nixpkgs.nixlore.dev>
References: <155130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155130#issuecomment-1014981854
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I played around a little bit more. With the new version I'm unable to launch "Epic Game Store". First there's a message about missing graphics drivers. After I launched it with the old bottles I got into the application, but it seems to crash and screen stays black.

Works fine for me
Can you provide more information?

There are bottle configuration file to share
![image](https://user-images.githubusercontent.com/43755002/149852240-fb376b6e-54e1-42c9-9444-e3f6b6f48ec0.png)

Option to write terminal output to file
```console
bottles 2>&1 | tee file.log
```
or if launched from nixpkgs git
``` console
NIXPKGS_GIT=$PWD
nix-shell -I nixpkgs=$NIXPKGS_GIT -p bottles --run bottles 2>&1 | tee file.log
```
Also, there are program's Health check
![image](https://user-images.githubusercontent.com/43755002/149854513-9e1af95c-9e77-4a5c-a3f7-cc8bf10ff3b4.png)

And screenshots will be fine to add too
