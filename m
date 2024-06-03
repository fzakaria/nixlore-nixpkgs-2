From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] Bluemail
Date: Mon, 03 Jun 2024 17:14:07 +0000
Message-ID: <154270.c2145733166@nixpkgs.nixlore.dev>
In-Reply-To: <154270@nixpkgs.nixlore.dev>
References: <154270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154270#issuecomment-2145733166
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to revive an older thread. But I was trying to use an overlay to add the `--disable-gpu-sandbox` option to my desktop file, but the deb file on archive.org is not working. 

```
nix log /nix/store/qn96imxs35lphj5gzb9sxrigpkw5rj1v-BlueMail.deb.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/qn96imxs35lphj5gzb9sxrigpkw5rj1v-BlueMail.deb.drv^*'

trying https://web.archive.org/web/20240208120704/https://download.bluemail.me/>
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     >
curl: (92) HTTP/2 stream 1 was not closed cleanly: INTERNAL_ERROR (err 2)
error: cannot download BlueMail.deb from any mirror
```

Has anyone else run into this?
