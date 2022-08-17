From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio.pkgs.gsm: 2016-08-25 -> 2021-05-05
Date: Wed, 17 Aug 2022 19:25:21 +0000
Message-ID: <182749.r1076281227@nixpkgs.nixlore.dev>
In-Reply-To: <182749@nixpkgs.nixlore.dev>
References: <182749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182749#pullrequestreview-1076281227
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to review this change, when running `nixpkgs-review pr 182749` and then running `grgsm_scanner`, I get the following error:
```
Traceback (most recent call last):
  File "/nix/store/0cmyn1r1ff2wgzkcmqsxmc4szjf8x2dm-gr-gsm-2021-05-05/bin/grgsm_scanner", line 24, in <module>
    from gnuradio import blocks
ModuleNotFoundError: No module named 'gnuradio'
```
How are you able to build and use gr-gsm?

Also the commit should be modified to be the same as the title of this PR. Currently it references `gnuradio-gsm`
