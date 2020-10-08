From: "hloeffler" <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Pinta to 1.7
Date: Thu, 08 Oct 2020 21:59:36 +0000
Message-ID: <99928.c705845833@nixpkgs.nixlore.dev>
In-Reply-To: <99928@nixpkgs.nixlore.dev>
References: <99928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99928#issuecomment-705845833
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because its not so easy:

```
/build/source/Pinta.Install.proj: error : Cannot copy /build/source/xdg/pinta.appdata.xml to /nix/store/3x0sgs4c0qvj2g65sfv3xyl0srzlgphz-pinta-1.7/share/metainfo/pinta.appdata.xml, as the source file doesn't exist.
        Task "Copy" execution -- FAILED
        Done building target "Install" in project "/build/source/Pinta.Install.proj".-- FAILED
Done building project "/build/source/Pinta.Install.proj".-- FAILED
```
