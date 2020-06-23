From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim plugins can't be updated (github 429)
Date: Tue, 23 Jun 2020 07:29:11 +0000
Message-ID: <91339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91339
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I can't update vim plugins.

1. The script doesn't auth to GitHub.

2. The script seems to hit GitHub with 30 parallel reqs which... GH doesn't like.

3. The script doesn't output anything verbosely so I have no idea what's doing on at runtime when trying to fix it.

4. I've tried to fix it and instead just... well, this is what it output, all at once, on my last attempt and I'm sort of just done with python for the night: https://gist.github.com/7c68e193b81f72a1d1944fc71868d97f


**To Reproduce**
Steps to reproduce the behavior:
1. Try to add a vim plugin `./update.py --add owner/repo`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91339
