From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ryujinx
Date: Wed, 10 Feb 2021 02:02:52 +0000
Message-ID: <112607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112607
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ryujinx crashes on startup. I tired deleting `.config/Ryujinx` and it still occured.

**To Reproduce**
<pre>% nix run nixos.ryujinx  -c Ryujinx
<font color="#34E2E2">00:00:00.476 |N| Application PrintSystemInfo: Ryujinx Version: 1.0.6498</font>
<font color="#34E2E2">00:00:00.501 |N| Application PrintSystemInfo: Operating System: Linux 5.4.95 #1-NixOS SMP Wed Feb 3 22:26:02 UTC 2021 (X64)</font>
<font color="#34E2E2">00:00:00.502 |N| Application PrintSystemInfo: CPU: Intel(R) Core(TM) i7-4720HQ CPU @ 2.60GHz</font>
<font color="#34E2E2">00:00:00.504 |N| Application PrintSystemInfo: Total RAM: 15467 MB</font>
<font color="#34E2E2">00:00:00.509 |N| Application PrintSystemInfo: Logs Enabled: Info, Warning, Error, Guest, Stub</font>
<font color="#FF6B6B">00:00:01.012 |E| Application : Unhandled exception caught: System.NullReferenceException: Object reference not set to an instance of an object.</font>
<font color="#FF6B6B">   at Ryujinx.Ui.MainWindow..ctor(Builder builder) in /build/source/Ryujinx/Ui/MainWindow.cs:line 105</font>
<font color="#FF6B6B">   at Ryujinx.Program.Main(String[] args) in /build/source/Ryujinx/Program.cs:line 138</font>
Unhandled exception. System.NullReferenceException: Object reference not set to an instance of an object.
   at Ryujinx.Ui.MainWindow..ctor(Builder builder) in /build/source/Ryujinx/Ui/MainWindow.cs:line 105
   at Ryujinx.Program.Main(String[] args) in /build/source/Ryujinx/Program.cs:line 138
zsh: abort (core dumped)  nix run nixos.ryujinx -c Ryujinx
</pre>

**Notify maintainers**
@IvarWithoutBones

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.95, NixOS, 21.03pre268206.536fe36e23a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(kevincox): `""`
 - channels(root): `"nixos-21.03pre268206.536fe36e23a, nixpkgs-21.03pre268731.078f8937952"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute:
- ryujinx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112607
