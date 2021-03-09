From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/privoxy: add https and settings options
Date: Tue, 09 Mar 2021 13:08:37 +0000
Message-ID: <115005.c793876019@nixpkgs.nixlore.dev>
In-Reply-To: <115005@nixpkgs.nixlore.dev>
References: <115005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115005#issuecomment-793876019
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I define multiple `forward` definitions? I've tried to migrate my config as follows:

```
    settings = {
      toggle = true;
      forward = "/  .";
      forward-socks5t = ".onion/ 127.0.0.1:9050 .";
      forward = "192.168.*.*/  .";
      forward = "10.*.*.*/  .";
      forward = "127.*.*.*/  .";
      forward = "localhost/  .";
    };
```

The problem is that it doesn't support more than one `forward` definition.
