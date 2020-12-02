From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflow/reviewdog: Add shellcheck GitHub Action
Date: Wed, 02 Dec 2020 03:10:10 +0000
Message-ID: <105641.c736959578@nixpkgs.nixlore.dev>
In-Reply-To: <105641@nixpkgs.nixlore.dev>
References: <105641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105641#issuecomment-736959578
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add a commit demonstrating where it triggers?

I have a test PR: https://github.com/lukegb/nixpkgs/pull/1

> How does it handle these errors?
> 
> ```
> SC1008: This shebang was unrecognized. ShellCheck only supports sh/bash/dash/ksh. Add a 'shell' directive to specify.
> 
> SC2148: Tips depend on target shell and yours is unknown. Add a shebang or a 'shell' directive.
> ```

At the moment, those are implicitly silenced for review purposes by virtue of being preexisting - if someone edits the shebang line then it'll complain, though.
