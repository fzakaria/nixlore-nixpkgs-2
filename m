From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Wed, 26 May 2021 00:10:27 +0000
Message-ID: <123426.c848361007@nixpkgs.nixlore.dev>
In-Reply-To: <123426@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#issuecomment-848361007
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back from reboot.

With the unsupported model:

```bash
$ scanimage -L
# ..
device `brother5:net1;dev0' is a Brother
```

With the supported one:

```bash
$ scanimage -L
# ..
device `brother5:net1;dev0' is a Brother livingRoom ADS-1200
```

That's nice, as exactly as expected.
