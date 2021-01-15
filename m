From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: check-meta: should we explicitly state broken reason?
Date: Fri, 15 Jan 2021 05:41:40 +0000
Message-ID: <109424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109424
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs we have many packages marked `broken`, usually come with a comment in code to state the reason. But it's unclear on running nix-build, we have to track in code to find that comment.

Should we make it or something like `meta.knownVulnerabilities`, a string explicitly stating the broken reason, so that user can know why immediately on evaluation?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109424
