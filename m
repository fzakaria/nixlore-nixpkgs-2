From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Sun, 12 Sep 2021 21:01:54 +0000
Message-ID: <136429.c917709633@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-917709633
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think it broke it for me, setting `programs.neovim.configure.packages.all.start` ended up with no plugins inside `vim-plugin-dir` 
![image](https://user-images.githubusercontent.com/40620903/133002654-e64ad610-31ae-4e9c-aab8-209bc019bd4a.png)
