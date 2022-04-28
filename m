From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: remote / remote-exec
Date: Thu, 28 Apr 2022 15:49:23 +0000
Message-ID: <170791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170791
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The `remote` CLI lets you execute long or computation-heavy tasks (e.g., compilation, integration tests, etc.) on a powerful remote host while you work on the source code locally. This process is known as remote execution and can enable remote build capabilities, among other things.

When you execute `remote <cmd>`, it will first sync your local workspace to the remote host you selected using `rsync`. It will then execute the command `<cmd>` on this host using `ssh` and finally, bring all the created/modified files back to your local workspace. `remote` supports a host of configuration options to allow for complete customization of patterns for files and folders to include during the synchronization process in both directions.

**Metadata**

* homepage URL: https://pypi.org/project/remote-exec/
* source URL: https://github.com/remote-cli/remote
* license: bsd2
* platforms: unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170791
