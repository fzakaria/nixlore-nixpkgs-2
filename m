From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-beta.2 -> 1.0.0-beta.4
Date: Wed, 01 Mar 2023 20:40:11 +0000
Message-ID: <218977.r1320589781@nixpkgs.nixlore.dev>
In-Reply-To: <218977@nixpkgs.nixlore.dev>
References: <218977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218977#pullrequestreview-1320589781
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built, tested and works TY!

```
1 package built:
pijul

$ /nix/store/513i3g7cqxzy6a2smnika69qwy9rwbga-nix-2.13.3/bin/nix-shell /home/fabian/.cache/nixpkgs-review/pr-218977/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-218977]$ cd

[nix-shell:~]$ cd Development/Open/pijul/

[nix-shell:~/Development/Open/pijul]$ pijul pull
Downloading changes [==================================>               ] 130/186                                                                 
  Downloading changes [==================================>               ] 130/186                                                               
             Applying [==================================================] 130/130                                                               
   Completing changes [==================================================] 0/0                                                                 
Outputting repository ↘                                                                                                                           

There were conflicts:

  - File has multiple names: "Cargo.lock"
  - File has multiple names: "Cargo.lock"

[nix-shell:~/Development/Open/pijul]$ rm Cargo.lock 

[nix-shell:~/Development/Open/pijul]$ pijul pull
Downloading changes [==================================================] 0/0                                                                   
Nothing to pull

  ```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
