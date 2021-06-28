From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia: unbreak
Date: Mon, 28 Jun 2021 20:48:51 +0000
Message-ID: <128498.c870031008@nixpkgs.nixlore.dev>
In-Reply-To: <128498@nixpkgs.nixlore.dev>
References: <128498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128498#issuecomment-870031008
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Although I wonder, why not remove the specific version from the dependencies instead of replacing them? That looks less painful to maintain.

```
-    "click==7.1.2",  # For the CLI
+    "click",  # For the CLI
```
