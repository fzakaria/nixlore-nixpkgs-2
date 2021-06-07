From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkexec` always fails (exit code 127)
Date: Mon, 07 Jun 2021 18:18:53 +0000
Message-ID: <126026.c856158605@nixpkgs.nixlore.dev>
In-Reply-To: <126026@nixpkgs.nixlore.dev>
References: <126026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126026#issuecomment-856158605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need

```nix
programs.zsh.enable = true;
```

in `configuration.nix` – home-manager cannot write to `/etc/shells`.
