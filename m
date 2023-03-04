From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: fix file picker and `substituteInPlace`
Date: Sat, 04 Mar 2023 16:31:27 +0000
Message-ID: <219170.r1325066740@nixpkgs.nixlore.dev>
In-Reply-To: <219170@nixpkgs.nixlore.dev>
References: <219170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219170#pullrequestreview-1325066740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whats with this dangling symlink?

```
 ▶ ls -lah result/bin/microsoft-edge-stable
lrwxrwxrwx root root 36 B Thu Jan  1 01:00:01 1970  result/bin/microsoft-edge-stable ⇒ /opt/microsoft/msedge/microsoft-edge
```
