From: "dbalmain" <dbalmain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome is super buggy/broken after a recent upgrade
Date: Thu, 20 Jul 2023 02:02:19 +0000
Message-ID: <242113.c1642996139@nixpkgs.nixlore.dev>
In-Reply-To: <242113@nixpkgs.nixlore.dev>
References: <242113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242113#issuecomment-1642996139
X-GitHub-Login: dbalmain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, `rm -rf .config/google-chrome/Default/GPUCache/` fixed my issues with browser as well.

@imincik  I'm not sure if you were in the same situation as me, but this didn't work for me because I'm using Chrome profiles. I had to delete all of the GPUCache folders.

```sh
find .config/google-chrome/ -type d -name GPUCache -exec rm -rf "{}" \;
```
