From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python.pkgs.pythonNamespacesHook: check parent directory exists before removing child
Date: Fri, 03 Dec 2021 01:38:36 +0000
Message-ID: <148038.c985142359@nixpkgs.nixlore.dev>
In-Reply-To: <148038@nixpkgs.nixlore.dev>
References: <148038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148038#issuecomment-985142359
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: azure.keyvault.keys azure.keyvault.secrets
/nix/store/lqpqc8fblk9q340hh2xa20aq18wbx8ga-python3.9-azure-keyvault-4.1.0
[17:22:49] jon@nixos ~/projects/nixpkgs (fix-pth-removal)
```

this was the previusly failing package
