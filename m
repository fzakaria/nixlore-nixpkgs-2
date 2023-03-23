From: "storopoli" <storopoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `tor-browser-bundle-bin` cannot run `tor` in the browser
Date: Thu, 23 Mar 2023 09:54:37 +0000
Message-ID: <222693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222693
X-GitHub-Login: storopoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I add `tor-browser-bundle-bin` to my `configuration.nix` I get this error in the Tor Browser.

![image](https://user-images.githubusercontent.com/43353831/227166535-8cea79b2-d3f6-4607-ac11-dbb468fe5e52.png)

Somehow it connects:
![image](https://user-images.githubusercontent.com/43353831/227166786-4da4a360-a5a9-4473-9a5f-61b922945f69.png)

### Notify maintainers

@offline @matejc @thoughtpolice @joachifm @hax404 @KarlJoad

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/mk5p8a7rqx54qdy557chl7l5cq8kjrgl-nix-info
copying path '/nix/store/mk5p8a7rqx54qdy557chl7l5cq8kjrgl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05.20230321.19cf008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222693
