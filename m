From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: syncthing-tray isn't dependent on syncthing
Date: Mon, 31 Jan 2022 08:49:45 +0000
Message-ID: <155481.c1025503836@nixpkgs.nixlore.dev>
In-Reply-To: <155481@nixpkgs.nixlore.dev>
References: <155481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155481#issuecomment-1025503836
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, syncthing-tray doesn't even work for me **with** syncthing installed.

I followed https://nixos.wiki/wiki/Syncthing

```
services = {
    syncthing = {
        enable = true;
        user = "michael";
        dataDir = "/home/michael/Sync";    # Default folder for new synced folders
        configDir = "/home/michael/.config/syncthing";   # Folder for Syncthing's settings and keys
    };
};
```

It successfully starts syncthing on http://127.0.0.1:8384/ , but syncthingtray still doesn't show anything.
