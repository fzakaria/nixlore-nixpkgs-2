From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 18:50:49 +0000
Message-ID: <130472.c881943326@nixpkgs.nixlore.dev>
In-Reply-To: <130472@nixpkgs.nixlore.dev>
References: <130472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130472#issuecomment-881943326
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: undefined variable 'version'                                                       
                                                                                          
       at /home/siraben/.cache/nixpkgs-review/pr-130472/nixpkgs/pkgs/development/libraries/clfft/default.nix:10:25:
                                             
            9|     repo = "clFFT";                                                                                                                                                   
           10|     rev = "refs/tags/v${version}";                                                                                                                                    
             |                         ^                                                  
           11|     sha256 = "134vb6214hn00qy84m4djg4hqs6hw19gkp8d0wlq8gb9m3mfx7na";
                                                                                          
       … while evaluating 'makeOverridable'     
```
