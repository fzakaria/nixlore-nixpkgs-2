From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciigraph: 0.5.1 -> 0.5.2
Date: Tue, 30 Mar 2021 15:25:59 +0000
Message-ID: <118024.r624403495@nixpkgs.nixlore.dev>
In-Reply-To: <118024@nixpkgs.nixlore.dev>
References: <118024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118024#pullrequestreview-624403495
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118024#issuecomment-810351603)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-118024]$ ping -i .2 google.com | grep -oP '(?<=time=).*(?=ms)' --line-buffered | ./results/asciigraph/bin/asciigraph -r -h 10 -w 40 -c "realtime plot data (google ping in ms) from stdin"
 15.77 ┤ ╭╮
 15.16 ┼─╯╰╮
 14.54 ┤   │
 13.93 ┤   ╰╮                                 ╭
 13.31 ┤    │                   ╭╮            │
 12.70 ┤    │     ╭╮           ╭╯╰╮  ╭─╮     ╭╯
 12.08 ┤    ╰╮  ╭─╯│         ╭─╯  ╰╮╭╯ ╰╮   ╭╯
 11.47 ┤     │╭─╯  ╰╮      ╭─╯     ╰╯   ╰╮  │
 10.85 ┤     ╰╯     │   ╭──╯             ╰──╯
 10.24 ┤            ╰╮ ╭╯
  9.62 ┤             ╰─╯
        realtime plot data (google ping in ms) from stdin
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
