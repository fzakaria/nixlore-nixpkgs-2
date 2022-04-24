From: "oati" <oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python310Packages.jupyter_server` fails to build due to DeprecationWarning
Date: Sun, 24 Apr 2022 09:52:33 +0000
Message-ID: <170074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170074
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Output
```
error: builder for '/nix/store/qdlp99232d45idldfxpvp9v21r53jk9f-python3.10-jupyterlab_server-2.12.0.drv' failed with exit code 5;
       last 10 log lines:
       > jupyterlab_server/translation_utils.py:48
       >   /build/jupyterlab_server-2.12.0/jupyterlab_server/translation_utils.py:48: DeprecationWarning: invalid escape sequence '\.'
       >     "jupyter\.lab\.toolbars/.*/label": "toolbar",
       >
       > jupyterlab_server/app.py:31
       >   /build/jupyterlab_server-2.12.0/jupyterlab_server/app.py:31: DeprecationWarning: metadata {'default': '2.12.0'} was set from the constructor. With traitlets 4.1, metadata should be set using the .tag() method, e.g., Int().tag(key1='value1', key2='value2')
       >     app_version = Unicode('', help='The version of the application.',
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > ============================= 6 warnings in 2.23s ==============================
       For full logs, run 'nix log /nix/store/qdlp99232d45idldfxpvp9v21r53jk9f-python3.10-jupyterlab_server-2.12.0.drv'.
```

### Full Logs
https://gist.github.com/oati/e1487741dc2f8aa55a0c15244cf17787

### Notify maintainers
@elohmeier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170074
