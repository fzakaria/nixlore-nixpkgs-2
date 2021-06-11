From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-httpauth: 4.3.0 -> 4.4.0
Date: Fri, 11 Jun 2021 09:35:21 +0000
Message-ID: <126533.r681640989@nixpkgs.nixlore.dev>
In-Reply-To: <126533@nixpkgs.nixlore.dev>
References: <126533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126533#pullrequestreview-681640989
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/126533#issuecomment-859442255)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-126533]$ ./results/onionshare/bin/onionshare-cli -v
[...]
[Jun 11 2021 11:31:39] Settings.__init__
[Jun 11 2021 11:31:39] Settings.load
[Jun 11 2021 11:31:39] Common.get_resource_path: filename=wordlist.txt
[Jun 11 2021 11:31:39] Common.get_resource_path: filename=wordlist.txt, path=/nix/store/a7w6xx9wc7z1kg5hv931yi1z76ap7djp-onionshare-cli-2.3.2/lib/python3.8/site-packages/onionshare_cli/resources/wordlist.txt
[Jun 11 2021 11:31:39] ModeSettings.load: creating /home/fabaff/.config/onionshare/persistent/unsecured-settle-revolving.json
[Jun 11 2021 11:31:39] ModeSettings.set: updating unsecured-settle-revolving: general.title = None
[Jun 11 2021 11:31:39] ModeSettings.set: updating unsecured-settle-revolving: general.public = False
[Jun 11 2021 11:31:39] ModeSettings.set: updating unsecured-settle-revolving: general.autostart_timer = 0
[Jun 11 2021 11:31:39] ModeSettings.set: updating unsecured-settle-revolving: general.autostop_timer = 0
[Jun 11 2021 11:31:39] ModeSettings.set: updating unsecured-settle-revolving: general.legacy = False
[Jun 11 2021 11:31:39] ModeSettings.set: updating unsecured-settle-revolving: general.client_auth = False
[Jun 11 2021 11:31:39] ModeSettings.set: updating unsecured-settle-revolving: share.autostop_sharing = True
usage: onionshare-cli [-h] [--receive] [--website] [--chat] [--local-only] [--connect-timeout SECONDS] [--config FILENAME] [--persistent FILENAME] [--title TITLE] [--public] [--auto-start-timer SECONDS] [--auto-stop-timer SECONDS] [--legacy] [--client-auth] [--no-autostop-sharing] [--data-dir data_dir]
                      [--webhook-url webhook_url] [--disable-text] [--disable-files] [--disable_csp] [-v]
                      [filename [filename ...]]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
