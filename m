From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: add extraPreStart option
Date: Sat, 05 Jun 2021 00:39:37 +0000
Message-ID: <125715.r676733037@nixpkgs.nixlore.dev>
In-Reply-To: <125715@nixpkgs.nixlore.dev>
References: <125715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125715#pullrequestreview-676733037
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
systemd.services.bind.preStart = ''
  # extra stuff here
'';
```

Is that not adequate? Or you think there are enough use cases that are popular enough to warrant an option?
