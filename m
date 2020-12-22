From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-spooler: init at 1.0.1
Date: Tue, 22 Dec 2020 20:06:13 +0000
Message-ID: <107381.c749751298@nixpkgs.nixlore.dev>
In-Reply-To: <107381@nixpkgs.nixlore.dev>
References: <107381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107381#issuecomment-749751298
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I didn't think of any other solution [...]

Would you mind thinking some more on it? I think conflicting with moreutils is hurting users.

I looked at the age of the two projects (ts and moreutils):
* I couldn't find the moreutils repo, but according to the blog (https://joeyh.name/blog/entry/moreutils/), the first version was created 14y 9m ago (2006-03). (And that included the 'ts' timestamper tool.)
* First commit in ts repo (https://vicerveza.homeunix.net/%7Eviric/wsgi-bin/hgweb.wsgi/ts/shortlog) was made 2007-03-21.

So that means moreutils took the ts name exactly one year ahead.

What I've been thinking:
* task-spooler can use the full name ("task-spooler") for the binary, and users can create their own aliases, if they want/need. (I think still using the abbreviated TS_* envvars etc. should be fine.)
* Find a new shortname, perhaps other than tsp in case you have negative associations towards that name? Some ideas: tsk (TaSK spooler), tp (Task sPooler), tss (TaSk Spooler), tsc (Task SCheduler(!?))...

Swapping the word Task with Job also opens up some possibilities: js :-P

What do you think?
