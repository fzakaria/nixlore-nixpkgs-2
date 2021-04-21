From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify cannot add local file
Date: Wed, 21 Apr 2021 14:53:22 +0000
Message-ID: <120070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120070
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When adding a local directory to spotify client, it always fails due to missing gtk schema(s)
**To Reproduce**
Steps to reproduce the behavior:
1. run `spotify`
2. open `Settings`
3. turn on `Show Local Files`
4. click `ADD A SOURCE` button

**Expected behavior**
Open a file chooser to select which directory to be added.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Running spotify with `--console` flag from console gives me
```
/nix/store/rajr6ndrlh4pirx9mq00m9h0ys5lx557-spotify-1.1.55.494.gca75f788/bin/.spotify-wrapped: /nix/store/z48avjcfcd0wvdnr7ykmylpgb427wsxn-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/rajr6ndrlh4pirx9mq00m9h0ys5lx557-spotify-1.1.55.494.gca75f788/bin/.spotify-wrapped)
/nix/store/xgf3hmgkvnlxgzgnzd8knyqjrslkmi9l-spotify-unwrapped-1.1.55.494.gca75f788/share/spotify/.spotify-wrapped: /nix/store/z48avjcfcd0wvdnr7ykmylpgb427wsxn-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/xgf3hmgkvnlxgzgnzd8knyqjrslkmi9l-spotify-unwrapped-1.1.55.494.gca75f788/share/spotify/.spotify-wrapped)
/nix/store/xgf3hmgkvnlxgzgnzd8knyqjrslkmi9l-spotify-unwrapped-1.1.55.494.gca75f788/share/spotify/.spotify-wrapped: /nix/store/z48avjcfcd0wvdnr7ykmylpgb427wsxn-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/xgf3hmgkvnlxgzgnzd8knyqjrslkmi9l-spotify-unwrapped-1.1.55.494.gca75f788/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/z48avjcfcd0wvdnr7ykmylpgb427wsxn-curl-7.74.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)

(.spotify-wrapped --console:13091): GLib-GIO-ERROR **: 14:51:57.142: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```
**Notify maintainers**

@eelco @ftrvxmtrx @sheenobu @mudri @timokau @ma27

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.13, NixOS, 20.09.3827.389249fa9b3 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-20.09.3827.389249fa9b3, nixos-unstable-21.05pre282843.dcdf30a78a5"`
 - channels(applePrincess): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120070
