From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/terminal-emulators: comply with mypy typecheck
Date: Mon, 13 Jun 2022 04:06:08 +0000
Message-ID: <177461.c1153440136@nixpkgs.nixlore.dev>
In-Reply-To: <177461@nixpkgs.nixlore.dev>
References: <177461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177461#issuecomment-1153440136
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with Python, so I'm not sure how best to write the following:

``` python3
if machine.shell is None:
    # throw, somehow
else:
    machine.shell.send(b"(run-in-this-term display-colour |& systemd-cat -t terminal) &\n")
```
