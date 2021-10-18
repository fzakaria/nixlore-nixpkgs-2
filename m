From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should libphonenumber propagate protobuf?
Date: Mon, 18 Oct 2021 21:43:01 +0000
Message-ID: <142146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142146
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the issue

>  Can libphonenumber propagate [protobuf]?

 - https://github.com/NixOS/nixpkgs/pull/130151#discussion_r731308405

All uses of `libphonenumber` in Nixpkgs seem to also require the use of `protobuf` as an undeclared dependency in build inputs.

I'm not sure when propagated inputs should be used, or even *if* they should be used.

Anyway, this is to get the ball rolling on the discussion, as this shouldn't be a task part of packaging something else.

cc @illegalprime @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142146
