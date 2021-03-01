From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: guard desktop file removal
Date: Mon, 01 Mar 2021 17:22:11 +0000
Message-ID: <113189.c788124244@nixpkgs.nixlore.dev>
In-Reply-To: <113189@nixpkgs.nixlore.dev>
References: <113189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113189#issuecomment-788124244
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should this fail? `rm -f` shouldn't care about missing files.
> 
> ```
>        -f, --force
>               ignore nonexistent files and arguments, never prompt
> ```

@SuperSandro2000 good question, IDK could you maybe have a look at the [log file](https://gist.githubusercontent.com/573/0f3e1f4c80183da5f6fd7a034d20a6a5/raw/2d4d80f4abb3fd68aa7ce338b4cbc11417fa4db2/rfhpc57x4qlf5scnnkg4iq6xkjvaby5z-qemu-5.2.0.drv.log) pls ?

Is there a special shell option set in the drv file to let this fail ?

EDIT: Maybe the error is smth else.
