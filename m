From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Sun, 28 Feb 2021 00:25:57 +0000
Message-ID: <114468.c787209385@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-787209385
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh heck, this update supposed to help with #103680 with similar problems.

Could you try to move cache?

```
mv .cache/Nextcloud/ .cache/Nextcloud_old
```

Also, if its important remove your Nextcloud instance URL from you first log.
