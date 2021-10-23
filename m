From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 23 Oct 2021 16:27:53 +0000
Message-ID: <119110.c950176975@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-950176975
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada plugins bcrypt and wrtc use precompiled binaries for specific platforms.
```
...
  "binary": {
    "module_name": "wrtc",
    "module_path": "./build/{configuration}/",
    "remote_path": "./{module_name}/v{version}/{configuration}/",
    "package_name": "{platform}-{arch}.tar.gz",
    "host": "https://node-webrtc.s3.amazonaws.com"
  },
...
```
