From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liquidsoap: no gstreamer packages are available
Date: Mon, 10 Oct 2022 20:32:58 +0000
Message-ID: <195411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195411
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
liquidsoap 'output.harbor(mount="test", format="foo/bar", %gstreamer, sine())'
```

reports 

```
2022/10/10 23:30:43 [clock.main:2] Error when starting test: Gstreamer.Error("no element \"appsrc\"")!
```

and quits.

### Expected behavior

We probably should make sure a variety of gst-plugins-base/good/bad/ugly are available to liq scripts.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@dali99 @ehmry

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195411
