From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Fri, 13 Jan 2023 05:27:33 +0000
Message-ID: <210375.c1381332845@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381332845
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not autostart `gpg-agent.service`:
```
systemctl --user status gpg-agent.service
○ gpg-agent.service - GnuPG cryptographic agent and passphrase cache
     Loaded: loaded (/run/current-system/sw/share/systemd/user/gpg-agent.service; static)
    Drop-In: /nix/store/xc24h8142gdzzm2zwnd1h1jb8iix7xrg-user-units/gpg-agent.service.d
             └─overrides.conf
     Active: inactive (dead)
TriggeredBy: ● gpg-agent.socket
       Docs: man:gpg-agent(1)

```
