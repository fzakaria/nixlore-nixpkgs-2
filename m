From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In krita, shift stays pressed when using the brush resize shortcut
Date: Sat, 14 Jan 2023 12:32:44 +0000
Message-ID: <210691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210691
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the shift+click input in krita to resize the brush size, it acts like shift is is stuck : clicking and dragging the cursor after that makes the brush change size instead of drawing and middle-click also behave like shift is pressed (it rotates instead of dragging the canvas).

It isn’t my keyboard and the issue stops if I put my cursor out of the windows and come back.
This issue doesn’t occur with the krita appimage 
This issue does't occur with  krita 5.0.2 from nixpkgs 22.05.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open krita (krita 5.1.3 in nixpkgs 22.11 or 5.1.4 in unstable)
2. Press shift, then left-click and drag the cursor to change the brush size
3. Stop pressing shift and stop clicking
4. Click again to draw, it changes the brush size instead of drawing  

### Expected behavior

That it doesn’t act like the shift key is stuck.

### Additional context

I’m using x11 (i3wm)
I made [a post on krita-artists forum](https://krita-artists.org/t/shift-stays-pressed-when-using-the-brush-resize-shortcut/55384/1)) where I found out that the appimage (5.1.1 and 5.1.5, couldn’t find 5.1.3 =/ ) didn’t have this behaviour.

### Notify maintainers
@abbradar @sifmelcara @nek0 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.1442.2dea8991d89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210691
