From: "pittma" <pittma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird@78: enable smartcard gpg support
Date: Wed, 18 Nov 2020 19:07:25 +0000
Message-ID: <98765.c729892214@nixpkgs.nixlore.dev>
In-Reply-To: <98765@nixpkgs.nixlore.dev>
References: <98765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98765#issuecomment-729892214
X-GitHub-Login: pittma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a slight modification to @vcunat's command above, I was able to get the pinentry prompt to pop up:

```shell
 LD_LIBRARY_PATH="$(nix-env -q --out-path gpgme | awk '{print $2}')/lib" thunderbird
```
