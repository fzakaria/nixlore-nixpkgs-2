From: "Clockwork-Muse" <Clockwork-Muse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for vscode-extensions.ms-vscode-remote.remote-containers
Date: Wed, 01 Nov 2023 15:41:55 +0000
Message-ID: <182397.c1789184983@nixpkgs.nixlore.dev>
In-Reply-To: <182397@nixpkgs.nixlore.dev>
References: <182397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182397#issuecomment-1789184983
X-GitHub-Login: Clockwork-Muse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kenranunderscore - If you manually install the [`common-utils` extension](https://github.com/devcontainers/features/tree/main/src/common-utils) (and don't use a base image with it built-in), you can manually set the UID of the internal user.

Keep in mind that if you persist the definition to a shared repo that this _might_ cause problems if the other users don't have the same UID and it doesn't automap.
