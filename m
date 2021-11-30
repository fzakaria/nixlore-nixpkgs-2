From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Tue, 30 Nov 2021 13:33:34 +0000
Message-ID: <145752.c982641246@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-982641246
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pythoninsider.blogspot.com/2021/11/python-399-hotfix-release-is-now.html

```
$ nix-build -A python39.tests
/nix/store/5gz3jwydvsplriijwm51hqcs00zjarvf-import-requests
/nix/store/apsyfzfb0c9yqffi0ys92ygl4rknxs1h-python-gdb
/nix/store/jznbnyblgdr2zq96arzgbw45gywccywc-python3-3.9.9-site-prefix-mypy-test
/nix/store/mnddxfm4m6sl3mwkzlg7yqvv4h1fljzj-python3-3.9.9-tests-nixenv
/nix/store/axvwihyxd75pwr0a88d4lrnvx1w9bb2n-python3-3.9.9-tests-nixenv-venv
/nix/store/3izskhg4psz760p3i23pw0p273y3bhi8-python3-3.9.9-tests-nixenv-virtualenv
/nix/store/qsnsnksca6fm1vqrba481ww2bh4prwq8-python3-3.9.9-tests-plain
/nix/store/gxxpq5if708v6yvfcyfvnsddc4w3yyla-python3-3.9.9-tests-plain-venv
/nix/store/wi6wigsvqwr5jdwfv2qr5zsf48xd785s-python3-3.9.9-env
```

@ofBorg build python39.tests
