From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn: 3.10.15 -> 3.14.2
Date: Sun, 21 May 2023 20:36:05 +0000
Message-ID: <232801.r1435588873@nixpkgs.nixlore.dev>
In-Reply-To: <232801@nixpkgs.nixlore.dev>
References: <232801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232801#pullrequestreview-1435588873
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When updating ivpn, we must also update ivpn-service.

```diff
ivpn-service = {
     modRoot = "daemon";
-    vendorHash = "sha256-9Rk6ruMpyWtQe+90kw4F8OLq7/JcDSrG6ufkfcrS4W8=";
+    vendorHash = "sha256-1bGh3Yvou+xnQvhj5T3Z3yq0agvk8BCUX+M83f+5qOg=";
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ wirelesstools ];
```
