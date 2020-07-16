From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser fails to start with webkit backend
Date: Thu, 16 Jul 2020 14:36:58 +0000
Message-ID: <93273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93273
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of qutebrowser (1.13.0, nixpkgs svn-revision: 234831.e97fdce4e1b) packaged in unstable fails to start with webkit backend. 

Forcing the backend in the resulting error dialog does nothing.

**To Reproduce**
Steps to reproduce the behavior:
1. set `c.backend = "webkit"` in `~/.config/qutebrowser/config.py`
2. start qutebrowser

**Screenshots**
![2020-07-16-164107_446x259_scrot](https://user-images.githubusercontent.com/11145016/87685301-8557fa00-c783-11ea-8472-c9241305b0eb.png)

**Notify maintainers**
@jagajaga @rnhmjoj @ebzzry

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93273
