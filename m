From: "tenaf0" <tenaf0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin, openjdk, openjfx: init at 20
Date: Wed, 28 Jun 2023 22:43:27 +0000
Message-ID: <232199.c1612208626@nixpkgs.nixlore.dev>
In-Reply-To: <232199@nixpkgs.nixlore.dev>
References: <232199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232199#issuecomment-1612208626
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sohalt @bachp This will resolve the merge conflict.

```
-  inherit mavenfod openjfx11 openjfx15 openjfx17 openjfx19;
+  inherit mavenfod openjfx11 openjfx15 openjfx17 openjfx19 openjfx20;
```

You can also find the rebased branch here: https://github.com/tenaf0/nixpkgs/tree/jdk20 , but I have no write access, nor do I want to take away Sohalt's contribution, I just needed this version of java.
