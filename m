From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs tracking issue
Date: Tue, 01 Jul 2025 10:15:13 +0000
Message-ID: <253465.c3023185246@nixpkgs.nixlore.dev>
In-Reply-To: <253465@nixpkgs.nixlore.dev>
References: <253465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253465#issuecomment-3023185246
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I noticed that `sudo-rs` (version 0.2.6) doesn't like the `--version` flag used with environment variables:
```sh
$ sudo --version
--version cannot be used together with environment variable
usage: sudo -h | -K | -k | -V
usage: sudo -v [-BknS] [-g group] [-u user]
usage: sudo -l [-BknS] [-g group] [-U user] [-u user] [command [arg ...]]
usage: sudo [-BknS] [-D directory] [-g group] [-u user] [-i | -s] [command [arg ...]]
usage: sudo -e [-BknS] [-D directory] [-g group] [-u user] file ...
```

Is this a known issue?

I can confirm that `sudo` (version 1.9.17) accepts this flag just fine.
