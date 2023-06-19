From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add program to update engine artifact hashes
Date: Mon, 19 Jun 2023 08:48:41 +0000
Message-ID: <228498.c1596771502@nixpkgs.nixlore.dev>
In-Reply-To: <228498@nixpkgs.nixlore.dev>
References: <228498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228498#issuecomment-1596771502
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried yours and got this output:
```
running with Args { hashes_nix_path: "../nixpkgs/pkgs/development/compilers/flutter/engine-artifacts/hashes.nix", channel: None, print: false }
get_engine_rev(https://raw.githubusercontent.com/flutter/flutter/stable/bin/internal/engine.version) -> 45f6e009110df4f34ec2cf99f63cf73b71b7a420

Downloaded 94%
finished getting sources
Error: Failed to extract engine-updater-tmp/https:__storage.googleapis.com_flutter_infra_release_flutter_45f6e009110df4f34ec2cf99f63cf73b71b7a420_linux-arm64_linux-arm64-flutter-gtk.zip. Contents:
===
<?xml version='1.0' encoding='UTF-8'?><Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Details>No such object: flutter_infra_release/flutter/45f6e009110df4f34ec2cf99f63cf73b71b7a420/linux-arm64/linux-arm64-flutter-gtk.zip</Details></Error>
===

Caused by:
    invalid Zip archive: Could not find central directory end
```
Strangely downloading took quite a while though
