From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option --help doesn't seem to work
Date: Mon, 17 May 2021 16:55:36 +0000
Message-ID: <115836.c842481655@nixpkgs.nixlore.dev>
In-Reply-To: <115836@nixpkgs.nixlore.dev>
References: <115836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115836#issuecomment-842481655
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally:

```
$ nixos-option -h
terminate called after throwing an instance of 'nix::UsageError'
  what():  unrecognised flag '-h'
Aborted (core dumped)
```

Dumping core when run with `-h` isn't a great user experience either
