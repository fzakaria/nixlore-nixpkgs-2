From: "spy4x" <spy4x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Sat, 23 Mar 2024 15:28:29 +0000
Message-ID: <223593.c2016525133@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-2016525133
X-GitHub-Login: spy4x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who tried everything above, but couldn't make it work - I found [github-copilot-intellij-agent](https://search.nixos.org/packages?channel=23.11&show=github-copilot-intellij-agent&from=0&size=50&sort=relevance&type=packages&query=Copilot) that patches copilot binary to make it work with NixOS. 

Just an additional step needed - symlinking the new binary (change IntelliJIdea2022.2 to your IDE model & version, like WebStorm2023.2):
```bash
ln -fs /run/current-system/sw/bin/copilot-agent ~/.local/share/JetBrains/IntelliJIdea2022.2/github-copilot-intellij/copilot-agent/bin/copilot-agent-linux
```
