From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsign2: init at 0.6.2
Date: Wed, 15 Mar 2023 09:33:37 +0000
Message-ID: <221247.r1341000517@nixpkgs.nixlore.dev>
In-Reply-To: <221247@nixpkgs.nixlore.dev>
References: <221247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221247#pullrequestreview-1341000517
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/221247#issuecomment-1469655731)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-221247]$ ./results/rsign2/bin/rsign generate
Please enter a password to protect the secret key.
Password: 
Password (one more time): 
Deriving a key from the password in order to encrypt the secret key... done

The secret key was saved as /home/fab/.rsign/rsign.key - Keep it secret!
The public key was saved as rsign.pub - That one can be public.

Files signed using this key pair can be verified with the following command:

rsign verify <file> -P RWTT10EPefSJYLoFaVdk5hu8cwFLgXsUb5bKmWyyDwmHav5aSechL0+F
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
