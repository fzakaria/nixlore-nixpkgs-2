From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restore python dependency validation
Date: Wed, 23 Aug 2023 00:28:17 +0000
Message-ID: <250865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250865
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I did not realize this when I was implementing installing using [installer](https://installer.pypa.io/en/stable/) instead of pip, but installer doesn't perform any dependency validation. I think we should restore this functionality. Should we use `pip install --dry-run` to do this as a pre-install step (does that even work)? Or maybe we can parse the metadata ourselves.

### Notify maintainers

@FRidh @mweinelt @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250865
