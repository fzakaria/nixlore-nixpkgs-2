From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unlocking broken on GNOME Wayland
Date: Wed, 03 Mar 2021 11:18:23 +0000
Message-ID: <114906.c789641446@nixpkgs.nixlore.dev>
In-Reply-To: <114906@nixpkgs.nixlore.dev>
References: <114906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114906#issuecomment-789641446
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce on 99ac41b7023 in a VM. Could you check the system journal if there are any errors?

Possibly also add the following to your configuration and reboot if the info in logs is not sufficient:

```nix
displayManager.gdm.debug = true;
desktopManager.gnome3.debug = true;
```
