From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azurePkgs: ensure azure namespace is specified
Date: Tue, 05 Apr 2022 06:47:38 +0000
Message-ID: <167248.c1088327749@nixpkgs.nixlore.dev>
In-Reply-To: <167248@nixpkgs.nixlore.dev>
References: <167248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167248#issuecomment-1088327749
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this helps but secret commands seem to work with upstream version
```
az keyvault secret list --vault-name my-vault
...
az keyvault secret show -n my-secret --vault-name my-vault
...
```
