From: "tobykurien" <tobykurien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: elinks 0.16.1.1 --enable-gemini configure flag
Date: Tue, 13 Jun 2023 09:32:52 +0000
Message-ID: <237525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237525
X-GitHub-Login: tobykurien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: elinks
- Latest released version: 0.16.1.1

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Please add the following `configureFlags` option in [the build script](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/browsers/elinks/default.nix#L37) to [enable Gemini support](https://github.com/rkd77/elinks/blob/master/configure.ac#L1642) in elinks:

```
  configureFlags = [
    "--enable-gemini"
    ...
  ]
```

**Notify maintainers**

maintainers: @iblech @gebner

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237525
