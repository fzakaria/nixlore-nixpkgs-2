From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: JetBrains `remote-dev-server`
Date: Mon, 03 Jan 2022 14:23:12 +0000
Message-ID: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JetBrains IDE products support "Remote Development" via a headless process running on the "server". They call this an "IDE backend" and the script to run it is named `remote-dev-server.sh`, see https://www.jetbrains.com/help/idea/2021.3/remote-development-overview.html#server_to_client

I did not manage to get this running with IDEA:

```
% /nix/store/3ljqlkcarzxpxzsilhcnm71d1kdmsxgc-idea-ultimate-2021.3/idea-ultimate-2021.3/bin/remote-dev-server.sh status $PWD
IDE config directory: /home/lorenz/.config/JetBrains/RemoteDev-IU/[REDACTED]
IDE system directory: /var/run/user/1000/.cache/JetBrains/RemoteDev-IU/[REDACTED]
cp: cannot stat '/nix/store/3ljqlkcarzxpxzsilhcnm71d1kdmsxgc-idea-ultimate-2021.3/idea-ultimate-2021.3/jbr': No such file or directory
```

It appears to me that the version packaged in Nipxkgs does not include JBR, see https://github.com/NixOS/nixpkgs/blob/75a86ab9f5691930f79de6c72e9f80eb280cf2dd/pkgs/applications/editors/jetbrains/default.nix#L310

It would be nice to get this feature working.

Maintainers: @edwtjo @gytis-ivaskevicius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153335
