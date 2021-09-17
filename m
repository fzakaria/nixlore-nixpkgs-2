From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.phik: fails to build/fetch: The requested URL returned error: 404
Date: Fri, 17 Sep 2021 21:26:21 +0000
Message-ID: <138328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138328
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.phik` fails build as: https://hydra.nixos.org/build/153079520

```
trying https://files.pythonhosted.org/packages/py2.py3/p/phik/phik-0.12.0-py3-none-any.whl
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download phik-0.12.0-py3-none-any.whl from any mirror
builder for '/nix/store/vb7vq8l8slbsd7gk5k78dadbvrmhsxb2-phik-0.12.0-py3-none-any.whl.drv' failed with exit code 1
```

### Notify maintainers

@melsigl 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.phik
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138328
