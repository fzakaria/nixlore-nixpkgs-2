From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: readelf: Error: /lib64/libtbb.so: Failed to read file header
Date: Tue, 25 Apr 2023 18:08:39 +0000
Message-ID: <214287.c1522205333@nixpkgs.nixlore.dev>
In-Reply-To: <214287@nixpkgs.nixlore.dev>
References: <214287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214287#issuecomment-1522205333
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blender 3.5 from Steam uses this library and it crashes after start with the message "File too short"

On my system it's an ASCII file with the following content:

```
INPUT (libtbb.so.2)
```

Looks like a special format that the dynamic loader in steam-run maybe doesn't understand.

PS: Running 23.05.20230422.6c43a34
