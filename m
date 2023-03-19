From: "amfl" <amfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemget: 1.8.0 -> 1.9.0
Date: Sun, 19 Mar 2023 03:13:05 +0000
Message-ID: <221774.r1347349061@nixpkgs.nixlore.dev>
In-Reply-To: <221774@nixpkgs.nixlore.dev>
References: <221774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221774#pullrequestreview-1347349061
X-GitHub-Login: amfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

Version shows 1.9.0:

```sh
$ gemget -v      
gemget v1.9.0
Commit: unknown
Built by: unknown
```

I can successfully download pages:

````sh
$ gemget gemini://gemini.cyberbot.space/smolzine/
Info: Started gemini://gemini.cyberbot.space/smolzine/

Info: Saved smolzine from URL gemini://gemini.cyberbot.space/smolzine/
$ ls
smolzine
$ head smolzine 
``` smolzine ascii art header
 ___              __ 
/ __) mmmm   ___ (  )   ▀▀█ ▀█▀ █▀▀▄ █▀▀
\__ \ m m m / _ \ )(__  ▄▀   █  █  █ █▀▀
(___/ m m m \___/(____) ▀▀▀ ▀▀▀ ▀  ▀ ▀▀▀
```
# smolZINE

A small...oops, smol gemzine. Community oriented and focused on curating the fun, cool and thought-provoking things geminauts of all stripes are writing.
````

Help file looks sensible:

```sh
$ gemget -h 2>&1 | head -n 2
Usage of gemget:
  -e, --add-extension          Add .gmi extensions to gemini files that don't have it, like directories.
```

Reviewed-by: amfl <amfl@users.noreply.github.com>
