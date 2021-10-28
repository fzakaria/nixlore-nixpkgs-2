From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of GitHub's CODEOWNERS feature (and replace it)
Date: Thu, 28 Oct 2021 18:25:10 +0000
Message-ID: <143441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143441
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it is totally, utterly broken.

- People are not getting pinged although they should #124085
- It's easy to accidentally ping **a lot** of people with a bad PR #143425
    - Things like this easily happen when switching the target branch of a PR from `master` to `staging`
    - According to @maralorn, wrong pings like these make up a significant proportion of their email inbox

Taken together, the feature very probably **causes more harm than good**. We should make it a priority to disable it, and maybe find an alternative that is less broken. My suggestion would be to add it as an OfBorg feature: https://github.com/NixOS/ofborg/issues/567

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143441
