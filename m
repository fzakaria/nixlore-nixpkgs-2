From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu 5.2.0: rm: cannot remove '.../share/applications/qemu.desktop': No such file or directory
Date: Mon, 25 Jan 2021 15:44:48 +0000
Message-ID: <110772.c766907632@nixpkgs.nixlore.dev>
In-Reply-To: <110772@nixpkgs.nixlore.dev>
References: <110772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110772#issuecomment-766907632
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you just try to `nix-build -A qemu` in a nixpkgs checkout?

On 68b6d6ca8e84a3f4840ec7f72278a038aefb3664:

```
❯ nix-build -A qemu -A qemu_kvm
/nix/store/2h7s274cwhw708giflvr1p3329ypm3vr-qemu-5.2.0
/nix/store/0qk0gwzcnkm3avavs821i5iksjzqz6pq-qemu-host-cpu-only-5.2.0
```
