From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tensorflow-tensorboard` build failure on x86_64-linux as of `390ace73`
Date: Mon, 28 Mar 2022 01:13:49 +0000
Message-ID: <166020.c1080078622@nixpkgs.nixlore.dev>
In-Reply-To: <166020@nixpkgs.nixlore.dev>
References: <166020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166020#issuecomment-1080078622
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is failing due to
```
ERROR: Could not find a version that satisfies the requirement google-auth-oauthlib<0.5,>=0.4.1 (from tensorboard) (from versions: none)
ERROR: No matching distribution found for google-auth-oauthlib<0.5,>=0.4.1
error: builder for '/nix/store/r19hk4fsndzzk8g0jdkbb1r6727k2dkz-python3.9-tensorflow-tensorboard-2.6.0.drv' failed with exit code 1;
```
