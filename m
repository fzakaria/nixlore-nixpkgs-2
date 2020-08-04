From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: service file naming breaks lookup via systemctl
Date: Tue, 04 Aug 2020 19:06:32 +0000
Message-ID: <94665.c668772469@nixpkgs.nixlore.dev>
In-Reply-To: <94665@nixpkgs.nixlore.dev>
References: <94665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94665#issuecomment-668772469
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try
```
systemctl status 'wireguard-wg0-peer-jNoocGTmICAKB8ksy\x2bGKqGfv2k8bXejPhCZq4vAjAUo\x3d.service'
```
with quotes. Otherwise the backslash is eaten by the shell.
