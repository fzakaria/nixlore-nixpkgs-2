From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-language-server: 1.0.2-next.0 -> 1.0.3
Date: Tue, 20 Dec 2022 13:58:36 +0000
Message-ID: <206998.c1359401109@nixpkgs.nixlore.dev>
In-Reply-To: <206998@nixpkgs.nixlore.dev>
References: <206998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206998#issuecomment-1359401109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this normal?
```
╭─[~/.cache/nixpkgs-review/pr-206998]
╰─ % /nix/store/1rsix3f0qri8ka7q6pv84zj3xy65rcbd-ansible-language-server-1.0.3/bin/ansible-language-server --help
/nix/store/1rsix3f0qri8ka7q6pv84zj3xy65rcbd-ansible-language-server-1.0.3/lib/node_modules/@ansible/ansible-language-server/node_modules/vscode-languageserver/lib/node/main.js:185
        throw new Error('Connection input stream is not set. ' + commandLineMessage);
        ^

Error: Connection input stream is not set. Use arguments of createConnection or set command line parameters: '--node-ipc', '--stdio' or '--socket={number}'
    at _createConnection (/nix/store/1rsix3f0qri8ka7q6pv84zj3xy65rcbd-ansible-language-server-1.0.3/lib/node_modules/@ansible/ansible-language-server/node_modules/vscode-languageserver/lib/node/main.js:18
5:15)
    at createConnection (/nix/store/1rsix3f0qri8ka7q6pv84zj3xy65rcbd-ansible-language-server-1.0.3/lib/node_modules/@ansible/ansible-language-server/node_modules/vscode-languageserver/lib/node/main.js:132
:12)
    at Object.<anonymous> (/nix/store/1rsix3f0qri8ka7q6pv84zj3xy65rcbd-ansible-language-server-1.0.3/lib/node_modules/@ansible/ansible-language-server/out/server/src/server.js:9:48)
    at Module._compile (node:internal/modules/cjs/loader:1159:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1213:10)
    at Module.load (node:internal/modules/cjs/loader:1037:32)
    at Module._load (node:internal/modules/cjs/loader:878:12)
    at Module.require (node:internal/modules/cjs/loader:1061:19)
    at require (node:internal/modules/cjs/helpers:103:18)
    at Object.<anonymous> (/nix/store/1rsix3f0qri8ka7q6pv84zj3xy65rcbd-ansible-language-server-1.0.3/lib/node_modules/@ansible/ansible-language-server/bin/ansible-language-server:7:3)
```
