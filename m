From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.64.2 -> 1.65.0
Date: Fri, 04 Mar 2022 14:26:59 +0000
Message-ID: <162758.c1059208615@nixpkgs.nixlore.dev>
In-Reply-To: <162758@nixpkgs.nixlore.dev>
References: <162758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162758#issuecomment-1059208615
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe someone will need to read https://code.visualstudio.com/updates/v1_65#_language-server-protocol and decide whether this is "compatible update" and good for backport.

I'd suspect it's compatible because it's a change in the vscode libraries and not the protocol. Is there any package in nixpkgs that somehow has vscode as a (non-vendored) dependency? I'd suspect no, thus no problem.
