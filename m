From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.4.6 -> 3.5.0
Date: Mon, 21 Mar 2022 11:35:21 +0000
Message-ID: <165036.c1073788599@nixpkgs.nixlore.dev>
In-Reply-To: <165036@nixpkgs.nixlore.dev>
References: <165036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165036#issuecomment-1073788599
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a build error:
```
yarn install v1.22.18
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
info There appears to be trouble with your network connection. Retrying...
[1/6] Validating package.json...
[2/6] Resolving packages...
[3/6] Fetching packages...
[4/6] Linking dependencies...
warning " > react-redux-loading-bar@4.0.8" has incorrect peer dependency "react-redux@^3.0.0 || ^4.0.0 || ^5.0.0".
warning Workspaces can only be enabled in private projects.
info There appears to be trouble with your network connection. Retrying...
[5/6] Building fresh packages...
warning Error running install script for optional dependency: "/build/mastodon-patched/node_modules/bufferutil: Command failed.
Exit code: 127
Command: node-gyp-build
Arguments:
Directory: /build/mastodon-patched/node_modules/bufferutil
Output:
/bin/sh: node-gyp-build: not found"
info This module is OPTIONAL, you can safely ignore this error
warning Error running install script for optional dependency: "/build/mastodon-patched/node_modules/utf-8-validate: Command failed.
Exit code: 127
Command: node-gyp-build
Arguments:
Directory: /build/mastodon-patched/node_modules/utf-8-validate
Output:
/bin/sh: node-gyp-build: not found"
info This module is OPTIONAL, you can safely ignore this error
[6/6] Cleaning modules...
info There appears to be trouble with your network connection. Retrying...
Done in 6.98s.
info There appears to be trouble with your network connection. Retrying...

```
