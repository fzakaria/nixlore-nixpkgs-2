From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_When_I_try_to_open_xxxfile._ipynb_in_pycharm_=EF=BC=8C_I_ge?= =?utf-8?q?t_the_error_=E2=80=9CJCEF_is_not_supported_in_this_env...?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 28 Jun 2024 10:01:34 +0000
Message-ID: <109347.c2196551720@nixpkgs.nixlore.dev>
In-Reply-To: <109347@nixpkgs.nixlore.dev>
References: <109347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109347#issuecomment-2196551720
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niknetniko the issue is still present, and it seems to be caused by some version mismatch:

```log
INFO - #c.i.p.i.b.AppStarter - boot library path: /nix/store/hv81cwj3p77z4z35rybjmkv7a3d8gymb-jetbrains-jdk-jcef-17.0.8-b1000.8/lib/openjdk/lib


WARN - #c.i.u.j.JBCefApp - JCEF: minimum supported CEF major version is 119, current is 111 (Use JBR bundled with the IDE)

SEVERE - #c.i.o.f.i.FileEditorManagerImpl - JCEF is not supported in this env or failed to initialize
java.lang.IllegalStateException: JCEF is not supported in this env or failed to initialize
	at com.intellij.ui.jcef.JBCefApp.getInstance(JBCefApp.java:157)
	...
```
