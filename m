From: "obj-obj" <obj-obj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to insert kernel parameters with spaces in them
Date: Sun, 10 Sep 2023 04:20:53 +0000
Message-ID: <254331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254331
X-GitHub-Login: obj-obj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple legitimate use-cases for this, one of which is the kernel parameter `acpi_osi="!Windows 2020"` to fix some issues with s2idle on the Framework laptop

Currently, if I try to add this kernel parameter, nix just gets angry at me:
![image](https://github.com/NixOS/nixpkgs/assets/57120300/eca872ce-d496-4f38-a36a-b500cfba4132)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254331
