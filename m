From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty-0.30.1/lib/kitty/terminfo: command not found
Date: Wed, 11 Oct 2023 12:49:58 +0000
Message-ID: <260427.c1757615588@nixpkgs.nixlore.dev>
In-Reply-To: <260427@nixpkgs.nixlore.dev>
References: <260427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260427#issuecomment-1757615588
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you aliasing sudo to doas? does doesn't even appear to support `-i` so I'm confused by the output. Can you try with just regular sudo or doas?

```
─❯ doas sh
sh-5.2# echo $TERM
xterm-kitty
sh-5.2# exit

─❯ sudo -i
[sudo] password for adam: 
[root@blank:~]# echo $TERM
xterm-kitty
```
