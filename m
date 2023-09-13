From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrokey-app2: init at 2.1.2
Date: Wed, 13 Sep 2023 10:35:39 +0000
Message-ID: <254924.c1717376028@nixpkgs.nixlore.dev>
In-Reply-To: <254924@nixpkgs.nixlore.dev>
References: <254924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254924#issuecomment-1717376028
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently stuck with a runtime error
```
Traceback (most recent call last):
  File "/nix/store/zw6rfm294xx3hmg9f7i4jm264ka6k4s0-nitrokey-app2-2.1.2/bin/.nitrokeyapp-wrapped", line 6, in <module>
    from nitrokeyapp.__main__ import main
  File "/nix/store/zw6rfm294xx3hmg9f7i4jm264ka6k4s0-nitrokey-app2-2.1.2/lib/python3.10/site-packages/nitrokeyapp/__main__.py", line 10, in <module>
    from nitrokeyapp.gui import GUI
  File "/nix/store/zw6rfm294xx3hmg9f7i4jm264ka6k4s0-nitrokey-app2-2.1.2/lib/python3.10/site-packages/nitrokeyapp/gui.py", line 19, in <module>
    from nitrokeyapp.about_dialog import AboutDialog
  File "/nix/store/zw6rfm294xx3hmg9f7i4jm264ka6k4s0-nitrokey-app2-2.1.2/lib/python3.10/site-packages/nitrokeyapp/about_dialog.py", line 7, in <module>
    from nitrokeyapp.ui.aboutdialog import Ui_AboutDialog
ModuleNotFoundError: No module named 'nitrokeyapp.ui.aboutdialog'
```
and to be honest I don't know even close to enough about Python to debug this. Help would be greatly appreciated. :)
