From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-colorschemes: Fix source hash
Date: Sun, 06 Jun 2021 18:09:43 +0000
Message-ID: <125603.c855438812@nixpkgs.nixlore.dev>
In-Reply-To: <125603@nixpkgs.nixlore.dev>
References: <125603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125603#issuecomment-855438812
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, very interesting indeed:

```
$ diffoscope --exclude-directory-metadata=yes downloaded-from-github cached-by-ronanmacf
--- downloaded-from-github
+++ cached-by-ronanmacf
├── file list
│ @@ -258,15 +258,14 @@
│  colors/cyberpunk.vim
│  colors/d8g_01.vim
│  colors/d8g_02.vim
│  colors/d8g_03.vim
│  colors/d8g_04.vim
│  colors/dante.vim
│  colors/dark-ruby.vim
│ -colors/darkBlue.vim
│  colors/darkZ.vim
│  colors/darkblack.vim
│  colors/darkblue.vim
│  colors/darkblue2.vim
│  colors/darkbone.vim
│  colors/darkburn.vim
│  colors/darkdevel.vim
│   --- downloaded-from-github/colors
├── +++ cached-by-ronanmacf/colors
│ ├── file list
│ │ @@ -255,15 +255,14 @@
│ │  cyberpunk.vim
│ │  d8g_01.vim
│ │  d8g_02.vim
│ │  d8g_03.vim
│ │  d8g_04.vim
│ │  dante.vim
│ │  dark-ruby.vim
│ │ -darkBlue.vim
│ │  darkZ.vim
│ │  darkblack.vim
│ │  darkblue.vim
│ │  darkblue2.vim
│ │  darkbone.vim
│ │  darkburn.vim
│ │  darkdevel.vim
```
