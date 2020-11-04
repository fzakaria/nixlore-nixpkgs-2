From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-markdown-composer: init at 2020-08-15
Date: Wed, 04 Nov 2020 21:34:25 +0000
Message-ID: <102824.r523747142@nixpkgs.nixlore.dev>
In-Reply-To: <102824@nixpkgs.nixlore.dev>
References: <102824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102824#pullrequestreview-523747142
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
propagatedBuildInputs = [ vim-markdown-composer-bin ];
```
is probably not needed if you're patching the location into the plugin
