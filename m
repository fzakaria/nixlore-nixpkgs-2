From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.64.2 -> 1.65.0
Date: Fri, 04 Mar 2022 13:33:35 +0000
Message-ID: <162758.r900228946@nixpkgs.nixlore.dev>
In-Reply-To: <162758@nixpkgs.nixlore.dev>
References: <162758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162758#pullrequestreview-900228946
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

vscode-fhs runs on x86_64-linux. Assuming there is no change request on the vscodium pull request.

Maybe someone will need to read https://code.visualstudio.com/updates/v1_65#_language-server-protocol and decide whether this is "compatible update" and good for backport.

---

Result of `nixpkgs-review pr 162758` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- vscode
- vscode-fhs
- vscode-with-extensions

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
