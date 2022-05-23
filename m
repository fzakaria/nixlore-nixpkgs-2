From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snazy: 0.9.0 -> 0.10.0
Date: Mon, 23 May 2022 19:38:26 +0000
Message-ID: <174155.r982264184@nixpkgs.nixlore.dev>
In-Reply-To: <174155@nixpkgs.nixlore.dev>
References: <174155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174155#pullrequestreview-982264184
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/174155#issuecomment-1135064928)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-174155]$ echo '{"the": {"msg": {"is": "message"}, "level": {"is": "INFO"}, "ts": [{"is": "2022-04-25T14:20:32.505637358Z"}]}}' | ./results/snazy/bin/snazy -k msg=/the/msg/is -k level=/the/level/is -k ts=/the/ts/0/is
INFO  14:20:32 message
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
