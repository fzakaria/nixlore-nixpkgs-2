From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buildBunModule
Date: Sun, 16 Jun 2024 10:46:12 +0000
Message-ID: <255890.c2171428801@nixpkgs.nixlore.dev>
In-Reply-To: <255890@nixpkgs.nixlore.dev>
References: <255890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255890#issuecomment-2171428801
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also want to mention that you could use the version and package name from the `package.json` file as default:

```nix
let
  packageJson = lib.importJSON "${src}/package.json";
  version = packageJson.version;
  pname = packageJson.name;
in
```
