From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: oci-containers.nix should fetch latest version of a container when :latest tag is selected
Date: Thu, 07 Jul 2022 01:55:46 +0000
Message-ID: <172765.c1176954502@nixpkgs.nixlore.dev>
In-Reply-To: <172765@nixpkgs.nixlore.dev>
References: <172765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172765#issuecomment-1176954502
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting
```nix
virtualisation.oci-containers.containers.<name>.extraOptions = [ "--pull=always" ]
```
might do the trick
