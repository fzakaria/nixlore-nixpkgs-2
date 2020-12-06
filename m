From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper has missing libraries
Date: Sun, 06 Dec 2020 19:40:20 +0000
Message-ID: <105961.c739552429@nixpkgs.nixlore.dev>
In-Reply-To: <105961@nixpkgs.nixlore.dev>
References: <105961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105961#issuecomment-739552429
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working on a patch as described above, I've fixed the not found libraries but now hyper crashes :
```

(hyper:32654): Gtk-WARNING **: 20:39:56.541: Theme parsing error: gtk.css:2:33: Failed to import: Erreur lors de l’ouverture du fichier /home/scott/.config/gtk-3.0/window_decorations.css : No such file or directory
Gtk-Message: 20:39:56.575: Failed to load module "colorreload-gtk-module"
[1m[47m[31mA JavaScript error occurred in the main process
[30mUncaught Exception:
Error: `node-pty` failed to load. Typically this means that it was built incorrectly. Please check the `readme.md` to more info.
    at createNodePtyError (/nix/store/k740vbjym8ga6qsinyvs8an94k2gq0wn-hyper-3.0.2/opt/Hyper/resources/app.asar/session.js:11:3)
    at Object.<anonymous> (/nix/store/k740vbjym8ga6qsinyvs8an94k2gq0wn-hyper-3.0.2/opt/Hyper/resources/app.asar/session.js:19:9)
    at Object.<anonymous> (/nix/store/k740vbjym8ga6qsinyvs8an94k2gq0wn-hyper-3.0.2/opt/Hyper/resources/app.asar/session.js:191:3)
    at Module._compile (internal/modules/cjs/loader.js:711:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:722:10)
    at Module.load (internal/modules/cjs/loader.js:620:32)
    at tryModuleLoad (internal/modules/cjs/loader.js:559:12)
    at Function.Module._load (internal/modules/cjs/loader.js:551:3)
    at Function._load (/nix/store/k740vbjym8ga6qsinyvs8an94k2gq0wn-hyper-3.0.2/opt/Hyper/resources/app.asar/plugins.js:77:29)
    at Module.require (internal/modules/cjs/loader.js:658:17)[0m
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
```
