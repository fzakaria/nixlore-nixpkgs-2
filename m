From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-icon-theme: remove darwin from platforms
Date: Sun, 14 Nov 2021 22:26:05 +0000
Message-ID: <145997.c968375002@nixpkgs.nixlore.dev>
In-Reply-To: <145997@nixpkgs.nixlore.dev>
References: <145997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145997#issuecomment-968375002
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also did you consider to remove/change the files that cause the hash mismatch?

Yes, but it is pretty much impossible
```console
$ fd | sort | uniq -iD | wc -l
178
```
