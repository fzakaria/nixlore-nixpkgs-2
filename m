From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Mon, 20 Dec 2021 12:48:31 +0000
Message-ID: <146994.c997895069@nixpkgs.nixlore.dev>
In-Reply-To: <146994@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#issuecomment-997895069
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest-xdist` seems to help the build get a bit further, but it's still resulting in an error:

```
=============================== warnings summary ===============================
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
../../nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
  /nix/store/ss47q6p4kczpmzshgr56wd9bqmg08ibm-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/config/__init__.py:1233: PytestConfigWarning: Unknown config option: python_paths
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/warnings.html
```

Are there more options that need to be set as `pytestFlagsArray`?
