From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Highlight important options in the module system documentation
Date: Sun, 19 Feb 2023 09:59:25 +0000
Message-ID: <217116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217116
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the feature

Some modules come with so many options that it's hard to get a feel for which ones typically need to be set.

### Proposed solution

Add another boolean flag to `mkOption` to indicate that an option is important.

Render important options with a highlight in search

Sort them to the top of the list in rendered documentation, like we do for `enable`.

### Alternatives

Require everyone to write "guide" documentation for setting up a configuration for the first time.
While this would be great, it's not feasible to force everyone, and the visibility of this documentation would still be limited.
With relatively low effort (a couple of bools) we get most of the benefit of such guide docs, and all of the benefit for simple modules that do not need a bunch of explanation and caveats in their setup.

Also note that this is a module system feature. This will be a useful feature for non-NixOS module system applications.

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217116
