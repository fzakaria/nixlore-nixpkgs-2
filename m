From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: colon-separated multi-device support
Date: Sun, 09 Jan 2022 15:42:04 +0000
Message-ID: <153095.c1008321328@nixpkgs.nixlore.dev>
In-Reply-To: <153095@nixpkgs.nixlore.dev>
References: <153095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153095#issuecomment-1008321328
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for clarification, with bcachefs you do something like?

```
{
  fileSystems."/" = {
    device = "/dev/sda1:/dev/sda2:/dev/sda3";
    fsType = "bcachefs";
  };
}
