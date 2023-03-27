From: "googleson78" <googleson78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs stack uses different hpack than upstream binary release
Date: Mon, 27 Mar 2023 13:36:57 +0000
Message-ID: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390
X-GitHub-Login: googleson78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `stack` that's currently in nixpkgs uses `hpack-0.35.2`, the official stack binary release uses `hpack-0.35.1`

For more details, I think the core issue is basically the same as https://github.com/NixOS/nixpkgs/issues/84820.

I think the fix is to change the version of `hpack` which the `stack` in nixpkgs is built with from `0.35.2` (which is the version of the `hpack` package in nixpkgs) to `0.35.1`.

### Notify maintainers

@cdepillabout @expipiplus1 @maralorn @sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223390
