From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default java.library.path not removed for jdk20
Date: Sun, 06 Aug 2023 17:57:37 +0000
Message-ID: <247551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247551
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I was checking https://github.com/NixOS/nixpkgs/pull/247542, I found that jdk20 outputs `no clang in java.library.path: /usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib`, and these paths obviously doesn't meet thet NixOS directory structure, are mutable, and can cause havoc on other Linux distributions.

There was already an issue #103493 here but it was thought to be fixed, despite just for 8, 11 and 17.

Related PR: https://github.com/NixOS/nixpkgs/pull/123708 https://github.com/NixOS/nixpkgs/pull/183760

Is there a good reason not to patch java.library.path for other jdk versions, or just because no one has hit a bug on those versions?

### Notify maintainers

@edwtjo @Sohalt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247551
