From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.3.3 -> 2.4
Date: Mon, 27 Sep 2021 09:34:30 +0000
Message-ID: <139606.c927694947@nixpkgs.nixlore.dev>
In-Reply-To: <139606@nixpkgs.nixlore.dev>
References: <139606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139606#issuecomment-927694947
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Your version of Tor is too old, stealth onion services are not supported
> 
> https://github.com/onionshare/onionshare/blob/cf9dfad1c62e826dfbe112566571a6600d51c230/cli/onionshare_cli/onion.py#L588

```
TypeError: create_ephemeral_hidden_service() got an unexpected keyword argument 'client_auth_v3'
```

That's because upstream now uses a custom version of the `stem` library.
https://github.com/onionshare/onionshare/blob/5de48bba6e3c17b0b45516fe536a3c500fab4fc4/cli/pyproject.toml#L32
