From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Thu, 21 Jan 2021 22:38:56 +0000
Message-ID: <108909.c764986797@nixpkgs.nixlore.dev>
In-Reply-To: <108909@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#issuecomment-764986797
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to provide `mkRenamedOptionModule` entries, like we usually do when moving things around?

I updated my nixpkgs checkout, and then got the following error message:

```
The option `services.xserver.libinput.tappingDragLock' does not exist. Definition values:
- In `/etc/nixos/modules/profiles/xserver.nix':
    {
      _type = "if";
      condition = true;
      content = false;
    }
```

I mean, I figured out how to migrate, but usually we do this where feasible.
