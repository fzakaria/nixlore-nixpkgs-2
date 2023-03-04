From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meta.mainProgram missing
Date: Sat, 04 Mar 2023 21:03:36 +0000
Message-ID: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

For many packages, `nix run` does not work, because `meta.mainProgram` is missing.

Example error:

```
[davidak@gaming:~]$ nix run nixpkgs#calls
error: unable to execute '/nix/store/b1ylix7xwgknn5pypja89nh6i2s80icz-calls-43.2/bin/calls': No such file or directory
```

I don't want to create issues for every case and would prefer a systematic solution.

**Please add any package name with this issue here or as comment!**

Affected packages:

- [ ] calls
- [ ] linphone

It would also be nice to add an automatic test if `meta.mainProgram` exist. Maybe it should be added to nixpkgs-review?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219567
