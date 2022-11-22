From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm17-ce: it's not possible to install graalvm components
Date: Tue, 22 Nov 2022 11:55:53 +0000
Message-ID: <202336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202336
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ gu install js
Error: Insufficient privileges for administration of the GraalVM installation. You need to become "root" user to perform administrative tasks on GraalVM.
NOTE: depending on your operating system, you may need to use OS tools to install or uninstall GraalVM components.

❯ sudo gu install js
[sudo] password for pavel:
Error: Insufficient privileges for administration of the GraalVM installation. You need to become "root" user to perform administrative tasks on GraalVM.
NOTE: depending on your operating system, you may need to use OS tools to install or uninstall GraalVM components.
```

Probably that should be somehow done in the formula itself

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202336
