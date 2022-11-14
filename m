From: "X9VoiD" <X9VoiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vsdbg not working in vscode
Date: Mon, 14 Nov 2022 06:56:48 +0000
Message-ID: <201137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201137
X-GitHub-Login: X9VoiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to use the C# debugger of VS Code's official C# extension. But just recently, (I'm not sure exactly when), it doesn't work anymore.

### Steps To Reproduce

1. Install VS Code FHS and .NET SDK.
2. Install the official C# extension.
3. `dotnet new xunit -n SomeRandomProject`
4. Open SomeRandomProject in VS Code
5. Wait for C# extension to finish installing and launching omnisharp.
6. Open SomeRandomProject/UnitTest1.cs and click `Debug test`

![image](https://user-images.githubusercontent.com/10338031/201594015-a9a19dbf-dd03-4df1-9786-5c8e22a0c0c8.png)

7. The debugger doesn't start and shows a warning.

![image](https://user-images.githubusercontent.com/10338031/201594342-dc88af60-e195-4ae1-9fb4-604698d3b29a.png)

### Expected behavior

Should run the test and the debugger as expected.

### Additional context
`vsdbg` is a proprietary debugger that only works on official Microsoft binaries.

### Notify maintainers
@eadwu @synthetica @maxeaubrey @bobby285271

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7, NixOS, 22.11 (Raccoon), 22.11pre425595.5f588eb4a95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(oscar): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201137
