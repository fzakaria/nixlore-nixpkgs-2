From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Staging next
Date: Thu, 26 Nov 2020 16:36:59 +0000
Message-ID: <104781.c734396557@nixpkgs.nixlore.dev>
In-Reply-To: <104781@nixpkgs.nixlore.dev>
References: <104781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104781#issuecomment-734396557
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python namespace hook is causing trouble @jonringer 
```
Enforcing PEP420 namespace: azure.keyvault
/nix/store/szhb6132xmkq3q3bn9zv0fynmcfykjml-findutils-4.7.0/bin/find: ‘/nix/store/0v1llc4mv94qsvixjfasiavkk63hk5zk-python3.7-azure-keyvault-certificates-4.2.1/lib/python3.7/site-packages/azure/__pycache__/’: No such file or directory
rm: missing operand
```
