From: "bckelley" <bckelley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VsCode is NOT unfree software
Date: Wed, 05 Jul 2023 16:33:27 +0000
Message-ID: <241716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241716
X-GitHub-Login: bckelley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
looking [here](https://search.nixos.org/packages?channel=unstable&show=vscode&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%5D%2C%22package_license_set%22%3A%5B%22Unfree%22%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=alpha_desc&type=packages&query=code) you list vscode as 'License: Unfree' but you can clearly see from their [repo](https://github.com/microsoft/vscode) that it's not it is clearly licensed under MIT. This makes it really hard to install using configuration.nix  when first installing NixOS

### Steps To Reproduce

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241716
