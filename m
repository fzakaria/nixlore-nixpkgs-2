From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warrant-lite: init at 1.0.4
Date: Tue, 08 Feb 2022 17:35:36 +0000
Message-ID: <158644.c1032880405@nixpkgs.nixlore.dev>
In-Reply-To: <158644@nixpkgs.nixlore.dev>
References: <158644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158644#issuecomment-1032880405
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

[nix-shell:~/.cache/nixpkgs-review/pr-158644]$ export USE_CLIENT_SECRET=True

[nix-shell:~/.cache/nixpkgs-review/pr-158644]$ export COGNITO_APP_WITH_SECRET_ID=48kn044a07obskirko9adh56b0

[nix-shell:~/.cache/nixpkgs-review/pr-158644]$ export COGNITO_CLIENT_SECRET=(reducted)

[nix-shell:~/.cache/nixpkgs-review/pr-158644]$ export COGNITO_TEST_USERNAME=foo

[nix-shell:~/.cache/nixpkgs-review/pr-158644]$ export COGNITO_TEST_PASSWORD=(reducted)

[nix-shell:~/.cache/nixpkgs-review/pr-158644]$ python3.10 ./results/python310Packages.warrant-lite/lib/python3.10/site-packages/warrant_lite/tests.py 
/home/alice/.cache/nixpkgs-review/pr-158644/./results/python310Packages.warrant-lite/lib/python3.10/site-packages/warrant_lite/tests.py:25: ResourceWarning: unclosed <ssl.SSLSocket fd=3, family=AddressFamily.AF_INET6, type=SocketKind.SOCK_STREAM, proto=6, laddr=('REDUCTED', 57182, 0, 0), raddr=('2406:da14:3c0:9b00:29c4:70b0:6a0d:7eb3', 443, 0, 0)>
  del self.wl
ResourceWarning: Enable tracemalloc to get the object allocation traceback
./home/alice/.cache/nixpkgs-review/pr-158644/./results/python310Packages.warrant-lite/lib/python3.10/site-packages/warrant_lite/tests.py:25: ResourceWarning: unclosed <ssl.SSLSocket fd=3, family=AddressFamily.AF_INET6, type=SocketKind.SOCK_STREAM, proto=6, laddr=('REDUCTED', 57186, 0, 0), raddr=('2406:da14:3c0:9b00:29c4:70b0:6a0d:7eb3', 443, 0, 0)>
  del self.wl
ResourceWarning: Enable tracemalloc to get the object allocation traceback
.
----------------------------------------------------------------------
Ran 2 tests in 0.839s

OK

```
Looks good to me
