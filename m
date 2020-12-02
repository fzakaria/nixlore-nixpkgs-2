From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] Network does not work (only ipv4)
Date: Wed, 02 Dec 2020 10:05:40 +0000
Message-ID: <105678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105678
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After updating my (netcup) VPS to 20.09 and rebooting, everything worked but IPv4. I don't know why, the logs did not indicate anything suspicious. A simple `ping -4 8.8.8.8` resulted in `network is unreachable`, a IPv6 ping worked (`ping heise.de` for example).

I'm not sure how to debug this.

**To Reproduce**

Boot a 20.09 on a VPS at netcup? Maybe?

**Expected behavior**

IPv4 should work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105678
