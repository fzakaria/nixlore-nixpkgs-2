From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: build with cmake
Date: Thu, 15 Jun 2023 15:21:34 +0000
Message-ID: <237939.c1593277892@nixpkgs.nixlore.dev>
In-Reply-To: <237939@nixpkgs.nixlore.dev>
References: <237939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237939#issuecomment-1593277892
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And changes in output looks promising:
```
 └── lib
     ├── libcapstone.a
     ├── libcapstone.so -> libcapstone.so.4
-    ├── libcapstone.so.4
+    ├── libcapstone.so.4 -> libcapstone.so.4.0.2
+    ├── libcapstone.so.4.0.2
     └── pkgconfig
         └── capstone.pc
```
