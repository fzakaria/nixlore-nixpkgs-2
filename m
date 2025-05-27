From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: syncthing: add support for untrusted folders
Date: Tue, 27 May 2025 17:40:08 +0000
Message-ID: <121286.c2913407105@nixpkgs.nixlore.dev>
In-Reply-To: <121286@nixpkgs.nixlore.dev>
References: <121286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121286#issuecomment-2913407105
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea, @senorsmile! I've expanded the [Sync folders and remote hosts](https://wiki.nixos.org/wiki/Syncthing#Sync_folders_and_remote_hosts) docs to include an example usage of `encryptionPasswordFile`.

Unfortunately, the new [`services.syncthing.settings.folders.<name>.devices.*.encryptionPasswordFile`](https://github.com/NixOS/nixpkgs/blob/fec41e7e9eee2c67e3884203ec7d736a3db91f7b/nixos/modules/services/networking/syncthing.nix#L537-L549) option doesn't seem to be documented on search.nixos.org: https://search.nixos.org/options?channel=unstable&show=services.syncthing.settings.folders.%3Cname%3E.devices&from=0&size=50&sort=relevance&type=packages&query=syncthing.
