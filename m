From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] python3Packages.notebook: disable networking tests on darwin
Date: Sat, 04 Dec 2021 13:19:02 +0000
Message-ID: <148507.c986026234@nixpkgs.nixlore.dev>
In-Reply-To: <148507@nixpkgs.nixlore.dev>
References: <148507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148507#issuecomment-986026234
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error log for `python39Packages.notebook`:
```
error: builder for '/nix/store/wrbzsk6ls7m1rl9ap3x6wp64ma5k14cb-python3.9-notebook-6.4.4.drv' failed with exit code 2;
       last 10 log lines:
       > ERROR notebook/tests/test_files.py - AttributeError: dlsym(RTLD_DEFAULT, GetM...
       > ERROR notebook/tests/test_gateway.py - AttributeError: dlsym(RTLD_DEFAULT, Ge...
       > ERROR notebook/tests/test_notebookapp.py - AttributeError: dlsym(RTLD_DEFAULT...
       > ERROR notebook/tests/test_notebookapp_integration.py - AttributeError: dlsym(...
       > ERROR notebook/tests/test_paths.py - AttributeError: dlsym(RTLD_DEFAULT, GetM...
       > ERROR notebook/tests/test_serverextensions.py - AttributeError: dlsym(RTLD_DE...
       > ERROR notebook/tests/test_traittypes.py - AttributeError: dlsym(RTLD_DEFAULT,...
       > ERROR notebook/tree/tests/test_tree_handler.py - AttributeError: dlsym(RTLD_D...
       > !!!!!!!!!!!!!!!!!!! Interrupted: 19 errors during collection !!!!!!!!!!!!!!!!!!!
       > ================= 2 deselected, 1 warning, 19 errors in 4.06s ==================
```
