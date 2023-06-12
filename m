From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poetry: 1.4.2 -> 1.5.1
Date: Mon, 12 Jun 2023 00:50:46 +0000
Message-ID: <233393.c1586405549@nixpkgs.nixlore.dev>
In-Reply-To: <233393@nixpkgs.nixlore.dev>
References: <233393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233393#issuecomment-1586405549
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: attribute 'fetchPypi' missing

       at /home/dessix/.cache/nixpkgs-review/pr-233393-5/nixpkgs/pkgs/tools/package-management/poetry/default.nix:14:15:

           13|         version = "3.12.0";
           14|         src = self.fetchPypi {
             |               ^
```
Looks like we've got a new type of failure on the latest `nixpkgs` caused by #234043.
