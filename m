From: "kamushadenes" <kamushadenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Wed, 10 Mar 2021 06:34:11 +0000
Message-ID: <114482.c794964313@nixpkgs.nixlore.dev>
In-Reply-To: <114482@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#issuecomment-794964313
X-GitHub-Login: kamushadenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uninstalling and reinstalling changed the error to now be on `pipewire-pulse`

```
Mar 10 03:04:18 enterprise pipewire-pulse[5160]: context 0x55ff52e25a30: can't load config pipewire-pulse.conf: No such file or directory. Using client.conf fallback
Mar 10 03:04:18 enterprise pipewire-pulse[5160]: context 0x55ff52e25a30: can't load client.conf config: No such file or directory
Mar 10 03:04:18 enterprise pipewire-pulse[5160]: failed to create context: No such file or directory
```

A reboot after that solved the issue.
