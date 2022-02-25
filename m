From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciigraph: 0.5.2 -> 0.5.3
Date: Fri, 25 Feb 2022 16:05:00 +0000
Message-ID: <161155.r893878305@nixpkgs.nixlore.dev>
In-Reply-To: <161155@nixpkgs.nixlore.dev>
References: <161155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161155#pullrequestreview-893878305
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 161155` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- asciigraph

Basic example from upstream README works too
```
$ seq 1 75 | /nix/store/lws2gi62sqjh41jmqwb1myrvacpk84y6-asciigraph-0.5.3/bin/asciigraph -h 10 -c "plot data from stdin"
 75.00 ┤                                                                     ╭────
 67.60 ┤                                                             ╭───────╯
 60.20 ┤                                                      ╭──────╯
 52.80 ┤                                               ╭──────╯
 45.40 ┤                                       ╭───────╯
 38.00 ┤                                ╭──────╯
 30.60 ┤                        ╭───────╯
 23.20 ┤                 ╭──────╯
 15.80 ┤          ╭──────╯
  8.40 ┤  ╭───────╯
  1.00 ┼──╯
                                   plot data from stdin

```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
