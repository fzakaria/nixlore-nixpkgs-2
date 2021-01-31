From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/boot: add includeDefaultModules option
Date: Sun, 31 Jan 2021 13:31:33 +0000
Message-ID: <111452.c770383106@nixpkgs.nixlore.dev>
In-Reply-To: <111452@nixpkgs.nixlore.dev>
References: <111452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111452#issuecomment-770383106
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good to me.
By the way, this note is from NixOS prehistory (at least 12 years old):
```
# Note: most of these (especially the SATA/PATA modules)
# shouldn't be included by default since nixos-generate-config
# detects them, but I'm keeping them for now for backwards
# compatibility.
```
It's probably a good time to remove them.
