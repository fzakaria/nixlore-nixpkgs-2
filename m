From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.30.0 -> 1.30.2
Date: Sat, 20 Mar 2021 19:06:53 +0000
Message-ID: <117030.c803447117@nixpkgs.nixlore.dev>
In-Reply-To: <117030@nixpkgs.nixlore.dev>
References: <117030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117030#issuecomment-803447117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When evaling with aliases disabled I get the following error:

```
error: --- EvalError ----------------------------------------------------------------------------------------------------------------------------------------------- nix-shellat: (284:9) in file: /home/hotpi/.cache/nixpkgs-review/pr-117030/shell.nix

   283|         xfce."xfce4-netload-plugin"
   284|         xfce."xfce4notifyd"
      |         ^
   285|         xfce."xfce4panel"

attribute 'xfce4notifyd' missing
(use '--show-trace' to show detailed location information)
```

which is most likely unrelated.
