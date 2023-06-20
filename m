From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: Update and add config options
Date: Tue, 20 Jun 2023 06:11:16 +0000
Message-ID: <238472.c1598172533@nixpkgs.nixlore.dev>
In-Reply-To: <238472@nixpkgs.nixlore.dev>
References: <238472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238472#issuecomment-1598172533
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this commit my grafana installation with pkgs.mysql80 now cannot start with error:
```
logger=migrator t=2023-06-20T06:05:52.767841772Z level=error msg="alert migration failure: could not get migration log" error="failed to check table existence: Error 1193: Unknown system variable 'tx_isolation'"
```
