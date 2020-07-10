From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: 0.10.0 -> 0.10.3, enable same features as upstream
Date: Fri, 10 Jul 2020 11:40:58 +0000
Message-ID: <89668.c656631141@nixpkgs.nixlore.dev>
In-Reply-To: <89668@nixpkgs.nixlore.dev>
References: <89668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89668#issuecomment-656631141
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`build_tags` and `go_version` work now
```
{
    "lncli": {
        "commit": "",
        "commit_hash": "",
        "version": "0.10.3-beta",
        "app_major": 0,
        "app_minor": 10,
        "app_patch": 3,
        "app_pre_release": "beta",
        "build_tags": [
            "autopilotrpc",
            "signrpc",
            "walletrpc",
            "chainrpc",
            "invoicesrpc",
            "watchtowerrpc"
        ],
        "go_version": "go1.14.3"
    },
    "lnd": {
        "commit": "",
        "commit_hash": "",
        "version": "0.10.3-beta",
        "app_major": 0,
        "app_minor": 10,
        "app_patch": 3,
        "app_pre_release": "beta",
        "build_tags": [
            "autopilotrpc",
            "signrpc",
            "walletrpc",
            "chainrpc",
            "invoicesrpc",
            "watchtowerrpc"
        ],
        "go_version": "go1.14.3"
    }
}
```
Very strong.
