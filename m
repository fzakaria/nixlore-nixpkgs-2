From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 30 Jan 2024 10:09:44 +0000
Message-ID: <225743.c1916499267@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1916499267
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some debugging, and thanks to some help from Hans de Goede and @puckipedia, I managed to get this working!

I cleaned up my patches and made an easy-to-include NixOS config snippet that people can

```
git clone https://code.tvl.fyi/depot.git:/users/flokli/ipu6-softisp.git
```

or
```
niv add git --repo 'https://code.tvl.fyi/depot.git:/users/flokli/ipu6-softisp.git' -n ipu6-softisp
```

It also includes a README, which is also accessible at https://code.tvl.fyi/about/users/flokli/ipu6-softisp .
