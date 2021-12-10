From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GRUB: error: couldn't find the chunk descriptor
Date: Fri, 10 Dec 2021 10:09:17 +0000
Message-ID: <150025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150025
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrade from NixOS 21.05 to 21.11 GRUB fails to boot

### Steps To Reproduce
1. nix-channel --add https://nixos.org/channels/nixos-21.11-small nixos
2. nix-channel --update
3. nixos-rebuild switch
4. reboot
5. grub doesn't get me far enough to pick an older configuration

### Expected behavior

NixOS booting.

### Screenshots

![grub](https://user-images.githubusercontent.com/24669/145556094-73dfb82f-64a4-4379-914f-959b1f984aaf.png)

### Additional context

The NixOS installation is fully encrypted, including /boot. But this worked before with 21.05, so what broke in 21.11?

### Notify maintainers

@samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150025
