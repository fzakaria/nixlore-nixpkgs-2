From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tuxfetch: init at 0.1.0
Date: Sat, 21 May 2022 10:40:57 +0000
Message-ID: <173307.r980816113@nixpkgs.nixlore.dev>
In-Reply-To: <173307@nixpkgs.nixlore.dev>
References: <173307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173307#pullrequestreview-980816113
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get the system's information:

```bash
...ew/pr-173307-1]$ ./results/tuxfetch/bin/tuxfetch 
         .LINUS.
        $GENTOO$     ,"""""""""""""".
       @portage@|    | Linux Rules! |
       M|@||@) M|   _;..............'
       @,-----,@| -'
      C ^\__/^ rust
     aur        arch
    rpm          suse
   deb            enos
   MMM            MMMM
   MMM            MMMM
 __| ".        |\OS"vim
 |    `.       | `' \al
/     \.______.|     .'
\____  |Windows|   .'Imma
     `-'       `--' god
                       thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Custom { kind: Other, error: "Cursor position detection timed out." }', src/main.rs:18:43
                note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
