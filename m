From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does Jami have a custom ffmpeg?
Date: Sat, 24 Dec 2022 14:32:43 +0000
Message-ID: <207574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207574
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm currently in the progress of [refactoring ffmpeg](https://github.com/NixOS/nixpkgs/pull/204198/). Why does Jami require a patched version? What's so special about it?

If it's just ffmpeg with hwaccel, we should provide that in regular plain old ffmpeg.  
What are the patches for?

cc @linsui

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207574
