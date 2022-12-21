From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.300.0-> 2.300.2
Date: Wed, 21 Dec 2022 11:32:18 +0000
Message-ID: <207089.c1361200584@nixpkgs.nixlore.dev>
In-Reply-To: <207089@nixpkgs.nixlore.dev>
References: <207089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207089#issuecomment-1361200584
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your first contribution to nixpkgs! 🎉 

Please rebase your commits. They need to follow the format `$packageName: fromVersion -> toVersion`. The prefix is rather important so that [ofBorg](https://github.com/NixOS/ofborg) builds the necessary derivations. While you're at it, just merge your two commits:

```
git reset --soft HEAD~2
git commit -m 'github-runner: 2.300.0-> 2.300.2'
```
