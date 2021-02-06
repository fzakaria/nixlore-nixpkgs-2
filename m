From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2c: add module to set up i2c permissions
Date: Sat, 06 Feb 2021 12:28:12 +0000
Message-ID: <111996.c774470134@nixpkgs.nixlore.dev>
In-Reply-To: <111996@nixpkgs.nixlore.dev>
References: <111996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111996#issuecomment-774470134
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was using "TAG+=uaccess" considered? Thoughts?

No, but it's a good idea to add it, thanks. I wouldn't rely entirely on it, though: it's still not a [documented feature](https://github.com/systemd/systemd/issues/4288) of logind and a group is necessary for daemons.
