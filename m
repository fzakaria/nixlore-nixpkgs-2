From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tere: init to 1.1.0 (how do I fix this?)
Date: Fri, 22 Jul 2022 23:53:15 +0000
Message-ID: <182519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182519
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to submit my new package for review, however I appear to have accidentally modified authorship of a totally unrelated commit #5c2b817. If someone can help me fix that I'd really appreciate it.

Here's the original notes:

A failing test was keeping Tere from building with buildRustPackage. I [confirmed with the
dev](https://github.com/mgunyho/tere/issues/44) it's known and ignored
so I commented it out with a patch.

This app isn't that useful until some [shell hooks have been
added.](https://github.com/mgunyho/tere#setup) So I hope to later add a config
option to home-manager such as:

```nix
programs.tere = {
  enabled = true;
  useBashIntegration = true;
  useFishIntegration = true;
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182519
base-commit: bc01a2be500c10f1507dcc8e98c9f5bd72c02aa3
