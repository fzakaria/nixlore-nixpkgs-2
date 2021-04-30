From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Fri, 30 Apr 2021 18:15:41 +0000
Message-ID: <120832.c830274241@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-830274241
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! Feedback:
> 
>     * not sure if github token has permissions to write to that branch for contributors that don't have write permission: [Synthetica9/nixpkgs-format-testbed#13](https://github.com/Synthetica9/nixpkgs-format-testbed/pull/13)

I do get a prompt to manually approve this in the webinterface.

>     * also needs a way to format changed files locally, easiest to start with a script, but that's simple to add once we settle on it

Wouldn't that just be `nixpkgs-fmt`?

>     * if nixpkgs-fmt changes the way something is formatted, it will auto-update - we probably want to pin it

Agreed!
