From: "Jake Stanger" <mail@jstanger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pterodactyl-daemon: remove redundant test file
Date: Sun, 07 Jun 2020 17:22:48 +0000
Message-ID: <89753.patch.fc159dd9136d@nixpkgs.nixlore.dev>
In-Reply-To: <89753@nixpkgs.nixlore.dev>
References: <89753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89753/commits/fc159dd9136d00f2bb754658c1a7d41585847db1
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../games/pterodactyl-daemon/package.json.bak | 79 -------------------
 1 file changed, 79 deletions(-)
 delete mode 100644 pkgs/games/pterodactyl-daemon/package.json.bak

diff --git a/pkgs/games/pterodactyl-daemon/package.json.bak b/pkgs/games/pterodactyl-daemon/package.json.bak
deleted file mode 100644
index 0e8faa72f4f0..000000000000
--- a/pkgs/games/pterodactyl-daemon/package.json.bak
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  "name": "pteronode",
-  "version": "0.0.0-canary",
-  "description": "Server management wrapper built for Pterodactyl Panel.",
-  "main": "index.js",
-  "directories": {
-    "test": "tests"
-  },
-  "scripts": {
-    "start": "node src/index.js | node_modules/bunyan/bin/bunyan -o short",
-    "test": "./node_modules/eslint/bin/eslint.js --quiet --config .eslintrc src scripts",
-    "configure": "node scripts/configure.js",
-    "diagnostics": "node scripts/diagnostics.js",
-    "migrate": "node scripts/migrate.js"
-  },
-  "repository": "git+https://github.com/pterodactyl/daemon.git",
-  "keywords": [
-    "pterodactyl",
-    "daemon",
-    "wings"
-  ],
-  "author": "Dane Everitt <dane@daneeveritt.com>",
-  "license": "MIT",
-  "bugs": {
-    "url": "https://github.com/pterodactyl/daemon/issues"
-  },
-  "engines": {
-    "node": ">=8.0.0"
-  },
-  "os": [
-    "linux"
-  ],
-  "homepage": "https://github.com/pterodactyl/daemon",
-  "devDependencies": {
-    "eslint": "4.16.0",
-    "eslint-config-airbnb": "16.1.0",
-    "eslint-plugin-import": "2.8.0",
-    "eslint-plugin-jsx-a11y": "6.0.3",
-    "eslint-plugin-lodash": "2.5.0",
-    "eslint-plugin-react": "7.5.1"
-  },
-  "dependencies": {
-    "ansi-escape-sequences": "^5.1.2",
-    "async": "2.6.1",
-    "bunyan": "^1.8",
-    "carrier": "^0.3",
-    "chokidar": "^3.3.1",
-    "compare-versions": "^3.2",
-    "create-output-stream": "^0.0.1",
-    "dockerode": "2.5.8",
-    "extendify": "^1.0",
-    "fs-extra": "^8.1.0",
-    "getos": "^3.1",
-    "ini": "^1.3",
-    "inquirer": "^5.0",
-    "ip-cidr": "^2.0.7",
-    "isstream": "^0.1",
-    "keypair": "^1.0",
-    "klaw": "^2.1",
-    "lodash": "^4.17.15",
-    "memory-cache": "^0.2",
-    "mime": "^2.4.4",
-    "mmmagic": "^0.5.3",
-    "moment": "^2.24.0",
-    "node-yaml": "^3.1",
-    "properties-parser": "^0.3",
-    "randomstring": "^1.1",
-    "request": "^2.87.0",
-    "restify": "^4.3.4",
-    "rfr": "^1.2",
-    "socket.io": "^2.0",
-    "socketio-file-upload": "^0.6",
-    "ssh2": "^0.6.1",
-    "ssh2-streams": "^0.2.1",
-    "tail": "^1.3.0",
-    "xml2js": "^0.4",
-    "yargs": "^10.1"
-  }
-}
