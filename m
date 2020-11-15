From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: 13.7.9 -> 13.9.5
Date: Sun, 15 Nov 2020 22:04:47 +0000
Message-ID: <103864.c727644769@nixpkgs.nixlore.dev>
In-Reply-To: <103864@nixpkgs.nixlore.dev>
References: <103864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103864#issuecomment-727644769
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've 'built' this and tried to run it, but ran into an issue.

```
[14087:1115/225901.762077:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/frbya7q8diihc7fqn9jdj8l548x5k9mm-drawio-13.9.5/share/draw.io/chrome-sandbox is owned by root and has mode 4755.
Trace/breakpoint trap (core dumped)
```

I have found the nixos option that changes this (`security.chromiumSuidSandbox.enable`), but unsure how to change it only for testing.
