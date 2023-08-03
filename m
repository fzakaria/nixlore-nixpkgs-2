From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud25Packages.apps.recognize: init at 3.3.6
Date: Thu, 03 Aug 2023 19:44:01 +0000
Message-ID: <211631.c1664551004@nixpkgs.nixlore.dev>
In-Reply-To: <211631@nixpkgs.nixlore.dev>
References: <211631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211631#issuecomment-1664551004
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the workaround above to edit the nextcloud-setup service and I got the following error from npm:
```
51 verbose lifecycle @tensorflow/tfjs-node@4.6.0~install: CWD: /var/lib/nextcloud/store-apps/recognize/node_modules/@tensorflow/tfjs-node
52 silly lifecycle @tensorflow/tfjs-node@4.6.0~install: Args: [ '-c', 'node scripts/install.js' ]
53 info lifecycle @tensorflow/tfjs-node@4.6.0~install: Failed to exec install script
54 silly lifecycle @tensorflow/tfjs-node@4.6.0~install: Returned: code: -2  signal: null
55 info lifecycle @tensorflow/tfjs-node@4.6.0~install: Failed to exec install script
56 verbose stack Error: @tensorflow/tfjs-node@4.6.0 install: `node scripts/install.js`
56 verbose stack spawn sh ENOENT
56 verbose stack     at Process.ChildProcess._handle.onexit (internal/child_process.js:277:19)
56 verbose stack     at onErrorNT (internal/child_process.js:472:16)
56 verbose stack     at processTicksAndRejections (internal/process/task_queues.js:82:21)
57 verbose pkgid @tensorflow/tfjs-node@4.6.0
58 verbose cwd /var/lib/nextcloud/store-apps/recognize/node_modules
59 verbose Linux 6.1.37
60 verbose argv "/nix/store/l831sxqicw9crp6naj7k538qfimdk1zd-nodejs-14.21.3/bin/node" "/nix/store/l831sxqicw9crp6naj7k538qfimdk1zd-nodejs-14.21.3/bin/npm" "rebuild" "@tensorflow/tfjs-node" "--build-addon-from-source" "--verbose"
```
