From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] viper4linux-gui: init at unstable-2022-04-23
Date: Tue, 26 Apr 2022 15:19:58 +0000
Message-ID: <156461.c1109930059@nixpkgs.nixlore.dev>
In-Reply-To: <156461@nixpkgs.nixlore.dev>
References: <156461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156461#issuecomment-1109930059
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000  I adjust the code a bit，and I think it should be ready for review

libviperfx use Non-GPL licenses , User must set `allowUnfree = true` to install it, using closed source libraries should be predictable

```
4. When you redistribute the contents of this repository in any form, please bring all of the contents described here to ensure that the users or recipients specify these terms.
```
I reserve these descriptions in `$out/share/licenses`
