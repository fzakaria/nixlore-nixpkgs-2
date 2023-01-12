From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Thu, 12 Jan 2023 21:45:24 +0000
Message-ID: <210375.c1381028886@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381028886
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might spot something I should remove but my both configuration.nix were minimal afaict. The only thing left is:
```nix
{ mailserver.enable = true; }
```
I wonder if there is a bug between agent and pinentry here only apparent in this minimal configuration.  

Debug messages are at 'Guru' so not sure if there is more I can do there.
