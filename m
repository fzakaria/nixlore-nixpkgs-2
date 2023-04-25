From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Tue, 25 Apr 2023 14:30:22 +0000
Message-ID: <201027.c1521892789@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1521892789
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange. According to `gsutil`, the file hasn't been updated recently at all...

```
$ gsutil ls -La gs://flutter_infra_release/flutter/1a65d409c7a1438a34d21b60bf30a6fd5db59314/linux-x64-profile/linux-x64-flutter-gtk.zip

gs://flutter_infra_release/flutter/1a65d409c7a1438a34d21b60bf30a6fd5db59314/linux-x64-profile/linux-x64-flutter-gtk.zip#1680887775934536:
    Creation time:          Fri, 07 Apr 2023 17:16:16 GMT
    Update time:            Fri, 07 Apr 2023 17:16:16 GMT
    Storage class:          STANDARD
    Content-Length:         10047452
    Content-Type:           application/zip
    Hash (crc32c):          SGemZg==
    Hash (md5):             4TkEBYyiYRdYJ/bPlfRCwQ==
    ETag:                   CMjwqvaimP4CEAE=
    Generation:             1680887775934536
    Metageneration:         1
    ACL:                    []
TOTAL: 1 objects, 10047452 bytes (9.58 MiB)
```
