From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest Steam Beta fails to load steamui.so
Date: Sun, 21 May 2023 04:32:23 +0000
Message-ID: <232971.c1556080274@nixpkgs.nixlore.dev>
In-Reply-To: <232971@nixpkgs.nixlore.dev>
References: <232971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232971#issuecomment-1556080274
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be due to a change in nixpkgs rather than steam, since this works for me on:

```
$ nixos-version --json | jq
{
  "nixosVersion": "23.05.20230518.48a0fb7",
  "nixpkgsRevision": "48a0fb7aab511df92a17cf239c37f2bd2ec9ae3a"
}
```

But it breaks for me when I update to:

```
$ nixos-version --json | jq
{
  "nixosVersion": "23.05.20230520.3005f20",
  "nixpkgsRevision": "3005f20ce0aaa58169cdee57c8aa12e5f1b6e1b3"
}
```
