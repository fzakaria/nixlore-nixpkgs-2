From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for vscode-extensions.ms-vscode-remote.remote-containers
Date: Sun, 18 Jun 2023 13:54:16 +0000
Message-ID: <182397.c1596156027@nixpkgs.nixlore.dev>
In-Reply-To: <182397@nixpkgs.nixlore.dev>
References: <182397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182397#issuecomment-1596156027
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that my UID (1001) was not being remapped to the UID of the `vscode` user in the container (1000) I changed my UID and now the extension works 🎉
