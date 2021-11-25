From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD Virtual-Machine (qemu) mode is not working
Date: Thu, 25 Nov 2021 15:42:55 +0000
Message-ID: <114194.c979313242@nixpkgs.nixlore.dev>
In-Reply-To: <114194@nixpkgs.nixlore.dev>
References: <114194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114194#issuecomment-979313242
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LXD has the ability to use env vars for many of the paths https://github.com/lxc/lxd/search?q=%2Fusr%2Fshare

```
func (d *qemu) ovmfPath() string {
    if os.Getenv("LXD_OVMF_PATH") != "" {
            return os.Getenv("LXD_OVMF_PATH")
    }

    return "/usr/share/OVMF"
}
```
