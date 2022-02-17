From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 17 Feb 2022 07:58:41 +0000
Message-ID: <129442.c1042668397@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-1042668397
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this is entirely a different issue (it probably is), but I can't even figure out how to get `fcitx5` to recognize `fcitx5-mozc`.
Using `fcitx5-configtool` doesn't even show mozc for me:

![image](https://user-images.githubusercontent.com/74805176/154430292-7d4e0905-5081-445d-a805-80c0022923f3.png)

I do have the following, so I don't quite get how this could happen.
```nix
{
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-mozc ];
  };
}
```

I'm on:
```sh-session
$ nixos-version
22.05pre352272.c5051e2b5fe (Quokka)
```
