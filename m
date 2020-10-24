From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manual: Attrset examples do not render correctly, showing as JSON instead
Date: Sat, 24 Oct 2020 02:46:01 +0000
Message-ID: <101525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101525
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider:

https://github.com/NixOS/nixpkgs/blob/7c2a362b58a1c2ba72d24aa3869da3b1a91d39e1/nixos/modules/services/continuous-integration/buildkite-agents.nix#L78-L85

The `example = { queue = "default"; docker = "true"; ruby2 ="true"; };` should render as

> **Example value** `{ queue = "default"; docker = "true"; ruby2 ="true"; };`

but renders as JSON:

> **Example value** `{"docker": "true", "queue": "default", "ruby2": "true"}`

---

Screenshot:

![image of attrset rendered as example](https://user-images.githubusercontent.com/399535/97066178-9c448e80-15b3-11eb-8bf3-3cce69e7f7c8.png)

---

This is confusing.

What can we do about it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101525
