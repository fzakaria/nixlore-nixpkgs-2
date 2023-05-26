From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Resend missed Nixpkgs Maintainers organization invites
Date: Fri, 26 May 2023 20:22:11 +0000
Message-ID: <234293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234293
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automated NixOS organization invites set up after https://github.com/NixOS/rfcs/pull/39 do not allow eligible users to request an invite again in case they missed it. Ideally there should be automation to allow such users to request another invite, but alternatively a manual solution works too.

This is now the case for at least two users, @ners (who asked me personally) and @hellwolf (see [here](https://discourse.nixos.org/t/join-the-package-maintainer-team/3751/63)). If you're also affected by this issue, please leave a comment.

Due to the fact that the implementation for these automatic invites appears to be [entirely closed-source](https://github.com/NixOS/nixos-org-configurations/blob/f27bdec45066d828dba681cc0d2655a4ad8edb0e/modules/rfc39.nix#L4) (Edit: Turns out some version of the source is at least [here](https://github.com/NixOS/rfc39)), there's no way for anybody to fix this themselves. It also appears that @grahamc is the sole person responsible for maintaining this, but I haven't gotten a response for 2 weeks now after asking to re-invite a user manually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234293
