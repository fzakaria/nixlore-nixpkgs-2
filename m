From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale: invalid version number in dashboard
Date: Sun, 19 Mar 2023 10:24:09 +0000
Message-ID: <221996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221996
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I recently submitted a pull request to update Tailscale in the NixOS repository (https://github.com/NixOS/nixpkgs/pull/221279). After updating my laptop, I noticed that Tailscale has indeed been updated.

However, upon checking the Tailscale dashboard, I discovered an issue with the displayed version number. Here's a screenshot that demonstrates the problem:

![image](https://user-images.githubusercontent.com/252042/226169006-6355db88-631e-4aed-80ca-37a3b34f3f4e.png)

It's possible that something has changed on Tailscale's end, which may require us to modify our build script accordingly. Unfortunately, I am not well-versed in Go yet and could use some assistance in resolving this issue.

Any help or guidance would be greatly appreciated.

Ping maintainers: @danderson @mbaillie @twitchyliquid64 @jk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221996
