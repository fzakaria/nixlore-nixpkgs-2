From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] team-list: add cuda team
Date: Sun, 02 Apr 2023 12:07:48 +0000
Message-ID: <224358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224358
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

CC @NixOS/cuda-maintainers 


We can also consider adding

```nix
maintainers = [ ... ] ++ optionals cudaSupport teams.cuda.members;
```

to packages like tensorflow, so that we get notifications for `tensorflowWithCuda` &c. I'm not sure if conditional meta is a particularly bad practice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224358
base-commit: e835abc046f5b6404523bf12021f0903d8edd2c1
