From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build Intel drivers on i686
Date: Tue, 14 Feb 2023 16:38:47 +0000
Message-ID: <214408.c1430045459@nixpkgs.nixlore.dev>
In-Reply-To: <214408@nixpkgs.nixlore.dev>
References: <214408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214408#issuecomment-1430045459
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's running already, I'd use `nixos-version` command.  Or for standard channels
```bash
cat /nix/var/nix/profiles/per-user/root/channels/nixos/.git-revision
```
