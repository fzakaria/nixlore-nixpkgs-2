From: "dennybaa" <dennybaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user configuration broken after system update, makes session fail
Date: Thu, 28 May 2026 17:46:56 +0000
Message-ID: <114140.c4566754723@nixpkgs.nixlore.dev>
In-Reply-To: <114140@nixpkgs.nixlore.dev>
References: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140#issuecomment-4566754723
X-GitHub-Login: dennybaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. It's not just nixos - any generic multiuser nix installation is affected.

```
❯ systemctl --user enable podman.socket
Created symlink /home/dennybaa/.config/systemd/user/podman.socket → /nix/store/kdqhmyvzbx5pyc0lkicrjj387j21p9w3-podman-5.7.0/share/systemd/user/podman.socket.
Created symlink /home/dennybaa/.config/systemd/user/sockets.target.wants/podman.socket → /nix/store/kdqhmyvzbx5pyc0lkicrjj387j21p9w3-podman-5.7.0/share/systemd/user/podman.socket.
```

Are there any good mitigations for this?
