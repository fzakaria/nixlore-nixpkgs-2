From: "Xyphyn" <Xyphyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks with `DBusActivatable=true` fail to start through menu
Date: Sun, 16 Jul 2023 02:32:24 +0000
Message-ID: <138956.c1636962802@nixpkgs.nixlore.dev>
In-Reply-To: <138956@nixpkgs.nixlore.dev>
References: <138956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138956#issuecomment-1636962802
X-GitHub-Login: Xyphyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like quite a critical issue, any updates? Same error.

```bash
➜  ~ gapplication launch org.gnome.Boxes         
error sending Activate message to application: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ExecFailed: Failed to execute program org.gnome.Boxes: No such file or directory
➜  ~ 
```
