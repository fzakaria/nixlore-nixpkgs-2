From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: Mozilla Location Service Key is missing
Date: Fri, 10 Jul 2020 04:02:36 +0000
Message-ID: <92825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92825
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Our source built `firefox` is missing a Mozilla Location Service Key.

We might want to see if we can get one in case our users want to use it instead of Google's.

from `about:support`:
```
Google Location Service Key 	Found
Google Safebrowsing Key 	Found
Mozilla Location Service Key 	Missing
Safe Mode 	false
Profiles 	about:profiles
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92825
