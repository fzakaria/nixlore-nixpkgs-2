From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Fri, 05 Nov 2021 00:10:47 +0000
Message-ID: <142171.c961528022@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-961528022
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 142171` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package built:
> > ```
> > * picom-next
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > Works now, please squash the commits as instructed and you're good to go.
> 
> How can I squash without write access. The drop down is usually next to the merge button

You need to squash manually in your fork and do a force push. Something like:

```
$ git remote add upstream https://github.com/NixOS/nixpkgs/
$ git fetch upstream
$ git rebase -i upstream/master # this will open your text editor so you can manually rebase your changes
$ git push --force
```
