From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Mon, 01 Nov 2021 08:11:04 +0000
Message-ID: <114051.c956021636@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-956021636
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it’s missing `python3Packages.distro` as well. Adding it results in another error:

```
Checking for network connection...
Downloading plug-in from:
warning: nixos distro is not found in AUTH_TYPES
error: /home/sephi/.hplip/hplip-3.20.11-plugin.run file does not match its checksum. File may have been corrupted or altered
```

I checked and the file `/home/sephi/.hplip/hplip-3.20.11-plugin.run` doesn’t exist.
