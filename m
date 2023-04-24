From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: broken webkit integration
Date: Mon, 24 Apr 2023 08:50:27 +0000
Message-ID: <227930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227930
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The webkit integration of telegram-desktop is broken, resulting in bots using https://core.telegram.org/bots/webapps to not work properly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a chat with the demo bot [@DurgerKingBot](https://t.me/durgerkingbot).
2. Click the "Order Food" button
3. Either telegram-desktop crashes, or the webview fails to render the webpage

### Expected behavior
The webkit integration works as shown in https://core.telegram.org/bots/webapps

### Additional information
Reference: https://github.com/NixOS/nixpkgs/pull/227608

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227930
