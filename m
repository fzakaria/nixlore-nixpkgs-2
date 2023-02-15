From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmodelica: OMEdit: diagram animation has no actual dynamic output (just shows static diagram)
Date: Wed, 15 Feb 2023 14:29:28 +0000
Message-ID: <216483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216483
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open `OMEdit`
2. open (e.g.) the `Modelica::StateGraph::FirstExample
3. simulate (with standard settings)
4. Select `FisrtExample` (diagram) tab in `Plotting` env
5. Play simulation => observe that just the static diagram is shown, i.e. the coloured state transitions are not visible. (Plotting variable values reveals that the result itself was correctly produced)

### Expected behavior

Diagram animations should be visible (they are under a non-nixos VM)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

I first suspected it had to do with wayland, but running the same `OMEdit` under `XWayland` doesn't make a difference.

### Notify maintainers

@balodja

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9-zen1, NixOS, 22.11 (Raccoon), 22.11.20230206.13fdd39`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/store/2pm6yhn34p2d9va8zd1d9w84csvqjwar-yxanhfaxn3z2rb2rhjg2jqlyiwajcdg7-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216483
