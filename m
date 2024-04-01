From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tree-sitter grammars
Date: Mon, 01 Apr 2024 09:40:37 +0000
Message-ID: <242138.c2029489886@nixpkgs.nixlore.dev>
In-Reply-To: <242138@nixpkgs.nixlore.dev>
References: <242138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242138#issuecomment-2029489886
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the following should be appended to `ignoredTreeSitterOrgRepos` in `update.nix`:

```nix
ignoredTreeSitterOrgRepos = [
  "..."
  # GitHub org page and actions
  ".github"
  "workflows"
  "fuzz-action"
  "parse-action"
  "parser-setup-action"
  "parser-test-action"
  "parser-update-action"
  "setup-action"
];
```
