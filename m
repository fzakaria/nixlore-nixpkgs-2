From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Wed, 10 Nov 2021 22:29:10 +0000
Message-ID: <145012.c965804788@nixpkgs.nixlore.dev>
In-Reply-To: <145012@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#issuecomment-965804788
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet investigated the config options and different folders it creates for settings/extensions, but this might be a good starting point for config options: https://github.com/gitpod-io/openvscode-server/blob/main/src/vs/server/serverEnvironmentService.ts

The main path I've followed for testing has been to launch the server directly, load the URL it outputs in a browser, try opening the terminal (tests that native code was built properly), then install the Nix extension and try opening the `nixpkgs` git repository as a folder to test file watching. So if you have any ideas for additional testing beyond that, that'd be great!
