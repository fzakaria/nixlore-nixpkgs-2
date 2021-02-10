From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nextcloud does not start
Date: Wed, 10 Feb 2021 11:13:09 +0000
Message-ID: <112640.c776635279@nixpkgs.nixlore.dev>
In-Reply-To: <112640@nixpkgs.nixlore.dev>
References: <112640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776635279
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I looked at the wrong service...

```
$ journalctl -u phpfpm-nextcloud.service -e
```

Gives me SQL errors. That seems to be happening after the upgrade to 20.0.7?
