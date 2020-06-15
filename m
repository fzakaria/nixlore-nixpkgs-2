From: "eliaslfox" <eliaslfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord fails to build on unstable
Date: Mon, 15 Jun 2020 12:31:09 +0000
Message-ID: <90475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90475
X-GitHub-Login: eliaslfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord fails to build on unstable

```
searching for dependencies of /nix/store/rqvq2j27zd5qbbqy5jcjxq22jq8if2yf-discord-0.0.10/opt/Discord/.Discord-wrapped
  libuuid.so.1 -> not found!
```

CC @ldesgoui @MP2E  @tadeokondrak   

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.16-hardened, NixOS, 20.09pre229574.0a146054bdf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(elf): `"nixpkgs-20.03.1619.ab3adfe1c76"`
 - channels(root): `"nixos-20.09pre229574.0a146054bdf, home-manager"`
 - nixpkgs: `/home/elf/.nix-defexpr/channels/nixpkgs`
```

```yaml
attribute: pkgs.discord
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90475
