From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rain: 1.2.0 -> 1.3.3
Date: Sun, 19 Feb 2023 04:37:55 +0000
Message-ID: <217061.r1304708752@nixpkgs.nixlore.dev>
In-Reply-To: <217061@nixpkgs.nixlore.dev>
References: <217061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217061#pullrequestreview-1304708752
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The version check is broken :(

```
       > Version string 'v1.3.2' not found!
       > The output was:
       > Rain v1.3.0 linux/amd64
```

Could be fixed upstream as well, but for now maybe we can hardcode "1.3.0" in the nix files?
