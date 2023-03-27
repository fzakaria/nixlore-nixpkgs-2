From: "jorisvandijk" <jorisvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use the GitHub Copilot plugin in Rider
Date: Mon, 27 Mar 2023 13:55:54 +0000
Message-ID: <223399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223399
X-GitHub-Login: jorisvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm unable to use the Copilot plugin in Rider as it won't let me log in and throws the following error:

*"Failed to initiate the GitHub login process. Please try again."*

### Steps To Reproduce
Steps to reproduce the behavior:
I am following the steps as provided in the [official documentation](https://docs.github.com/en/copilot/getting-started-with-github-copilot/getting-started-with-github-copilot-in-a-jetbrains-ide).

### Expected behavior
I would expect it to open a webbrowser and let me connect the GitHub account to Rider.

### Screenshots
![Screenshot of the error in Rider](https://i.imgur.com/UqIAuw7.png)

### Additional context
I can manually connect my GitHub account in the settings in Rider, but that is apparently not enough for the Copilot plugin.

### Notify maintainers
@raphaelr 

### Metadata
```
 ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 22.11 (Raccoon), 22.11.3339.da26ae9f6ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(joris): `"home-manager-22.11.tar.gz"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223399
