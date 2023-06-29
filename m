From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snazy: 0.50.0 -> 0.51.2
Date: Thu, 29 Jun 2023 23:57:49 +0000
Message-ID: <240363.r1506265853@nixpkgs.nixlore.dev>
In-Reply-To: <240363@nixpkgs.nixlore.dev>
References: <240363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240363#pullrequestreview-1506265853
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The submission as a whole is looking good to me.
I have build the package and successfully ran `snazy --help`, `snazy --version`, as well as `echo '{"the": {"msg": {"is": "message"}, "level": {"is": "INFO"}, "ts": [{"is": "2022-04-25T14:20:32.505637358Z"}]}}' | snazy -k msg=/the/msg/is -k level=/the/level/is -k ts=/the/ts/0/is`.

Reviewed-by: clerie <clerie@users.noreply.github.com>
