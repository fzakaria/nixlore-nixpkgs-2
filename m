From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Fri, 21 May 2021 18:10:09 +0000
Message-ID: <123426.c846144008@nixpkgs.nixlore.dev>
In-Reply-To: <123426@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#issuecomment-846144008
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * citrix_workspace
> 
> * citrix_workspace_20_04_0
> 
> * citrix_workspace_20_06_0
> 
> * citrix_workspace_20_09_0
> 
> * citrix_workspace_20_10_0
> 
> * citrix_workspace_20_12_0
> 
> * citrix_workspace_21_01_0
> 
> * gns3-server

These packages fail to build in master too.
- citrix_workspace* need manual downloads after accepting a eula (which I'm not interested in doing).
- gns3-server is missing a dependency 

nixos-install-tools I'm a bit confused about, it builds fine in my branch and in the nixpkgs-review shell:
```
[nix-shell:~/.cache/nixpkgs-review/pr-123426-2/nixpkgs]$ nix-build -A nixos-install-tools
/nix/store/kccc3lz58nanfby3qi5rb95ksi1irfsn-nixos-install-tools-21.05pre-git
```
