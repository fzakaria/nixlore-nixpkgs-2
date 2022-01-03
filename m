From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove `programs.unity3d.enable` option alias to `security.chromiumSuidSandbox.enable`
Date: Mon, 03 Jan 2022 15:47:35 +0000
Message-ID: <153350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153350
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that really intended? It doesn't seem like the chromium suid sandboxing setting has anything to do with unity, and it certainly doesn't "enable" unity3d, as far as I can tell. The change was introduced two years ago with seemingly no explanation: https://github.com/NixOS/nixpkgs/commit/4ee3e8b21dfeaf236b86a0c109953dd809a77e64

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153350
