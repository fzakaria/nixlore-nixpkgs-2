From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update settings after Gnome 40 update
Date: Sun, 16 May 2021 19:17:36 +0000
Message-ID: <123265.c841863914@nixpkgs.nixlore.dev>
In-Reply-To: <123265@nixpkgs.nixlore.dev>
References: <123265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123265#issuecomment-841863914
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is super weird. Could you try if adding

```nix
  systemd.packages = [ pkgs.dconf ];
```

to your configuration fixes it?
