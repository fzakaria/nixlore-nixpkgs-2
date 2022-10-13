From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: make fonts directory writable
Date: Thu, 13 Oct 2022 13:59:21 +0000
Message-ID: <195808.c1277660005@nixpkgs.nixlore.dev>
In-Reply-To: <195808@nixpkgs.nixlore.dev>
References: <195808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195808#issuecomment-1277660005
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These directories are the same, is this intended?
```
        uploadsDir = mkOption {
          type = types.path;
          default = "/var/lib/wordpress/${name}/uploads";
          description = lib.mdDoc ''
            This directory is used for uploads of pictures. The directory passed here is automatically
            created and permissions adjusted as required.
          '';
        };

        fontsDir = mkOption {
          type = types.path;
          default = "/var/lib/wordpress/${name}/uploads";
          description = lib.mdDoc ''
            This directory is used to download fonts from a remote location, e.g.
            to host google fonts locally.
          '';
        };
```
