From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: init at 1.9.2-1
Date: Wed, 05 Apr 2023 13:41:09 +0000
Message-ID: <224794.c1497508254@nixpkgs.nixlore.dev>
In-Reply-To: <224794@nixpkgs.nixlore.dev>
References: <224794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224794#issuecomment-1497508254
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maintainers: add jedsek` should be moved before `bilibili: init at 1.9.2-1`. This can be done in

```
$ git rebase -i HEAD~2
```

Otherwise, LGTM.
