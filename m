From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: 2.13.0 -> 2.14.1
Date: Sun, 01 Nov 2020 09:17:49 +0000
Message-ID: <102318.c720058235@nixpkgs.nixlore.dev>
In-Reply-To: <102318@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318#issuecomment-720058235
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
-Build console UI.............. : yes
+Build console UI.............. : no
```
I'm not sure if people used it.  I didn't even know about it :-)
I found out in [the NEWS](https://pidgin.im/posts/2020-06-2.14.0-released/); most likely it's just about packaging the `gnt` library that's been separated since 2.14.  It will surely be tiny, so I suppose it will be better to keep the console UI.
