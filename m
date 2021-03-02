From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build Hello world
Date: Tue, 02 Mar 2021 16:09:04 +0000
Message-ID: <114787.c789020713@nixpkgs.nixlore.dev>
In-Reply-To: <114787@nixpkgs.nixlore.dev>
References: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787#issuecomment-789020713
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And also you need an `.agda-lib` file in the project root:
>
> ```
> name: <library name>
> depend:
>     standard-library
> include: src
> ```
I believe instead of the `.agda-lib` file you could also add `standard-libary` to `$HOME/.agda/defaults`.
