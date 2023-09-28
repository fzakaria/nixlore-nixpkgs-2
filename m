From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: erlang and elixir broken on macOS Sonoma
Date: Thu, 28 Sep 2023 18:39:29 +0000
Message-ID: <257880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257880
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since upgrading to macOS Sonoma today, neither erl nor elixir work anymore. Both yield a "Bus error: 10".

The same behavior has been reported since January on the Elixir Forums https://elixirforum.com/t/bus-error-after-upgrading-to-sonoma-beta/56354

I've also just re-installed nixos on my mac entirely, wiping /nix etc. Same behavior.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update from Ventura to Sonoma
2. run nix-shell -p elixir
3. run elixir -V or erl -V
4. see "Bus error: 10"

### Expected behavior
Have them both work as expected? :)


### Notify maintainers
@ankhers @Br1ght0ne @DianaOlympos @gleber @happysalada @minijackson @yurrriq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257880
