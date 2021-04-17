From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IntelliJ IDEA Ultimate 2021.1 crashes on startup
Date: Sat, 17 Apr 2021 17:58:42 +0000
Message-ID: <119618.c821862213@nixpkgs.nixlore.dev>
In-Reply-To: <119618@nixpkgs.nixlore.dev>
References: <119618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119618#issuecomment-821862213
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the problem as well with current master.
You can test like this:

```console
$ nix-store -r /nix/store/fdm073xb89p4l0536q0xng80i0d7pvy8-idea-ultimate-2021.1/bin/idea-ultimate
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/fdm073xb89p4l0536q0xng80i0d7pvy8-idea-ultimate-2021.1
$ /nix/store/fdm073xb89p4l0536q0xng80i0d7pvy8-idea-ultimate-2021.1/bin/idea-ultimate
```
