From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 22:16:24 +0000
Message-ID: <97298.c689165167@nixpkgs.nixlore.dev>
In-Reply-To: <97298@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#issuecomment-689165167
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get the setlocale warning on my NixOS setup.
It comes from the original `filebot.sh` where it does the following:
```sh
# force JVM language and encoding settings
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
```
I don't think we should touch that.
