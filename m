From: "bmilanov" <bmilanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-ozone: init at 3.22a
Date: Sat, 13 Feb 2021 12:09:16 +0000
Message-ID: <108868.c778609205@nixpkgs.nixlore.dev>
In-Reply-To: <108868@nixpkgs.nixlore.dev>
References: <108868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108868#issuecomment-778609205
X-GitHub-Login: bmilanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting the following error:
> 
> ```
> $ ./result/Ozone
> ./result/Ozone: error while loading shared libraries: libjlinkarm.so.6: cannot open shared object file: No such file or directory
> ```

Hi!

ibjlinkarm.so.6 is included in the Ozone archive.

Can you post the output of:

`ldd ./result/Ozone`

and

`ldd /nix/store/zln9dzig6k3b7zjni6y3h2i2rmk0skj0-segger-ozone-3.22a/lib/libjlinkarm.so.6.88.2`

Could I have missed a transitive dependency?
