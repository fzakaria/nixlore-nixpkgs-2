From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Thu, 28 Apr 2022 00:38:15 +0000
Message-ID: <170283.c1111612969@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#issuecomment-1111612969
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, I'm pretty introverted and spent 4h+ today on calls doing very mentally taxing social, extroverted stuff. Part of it was meeting with people to discuss this very PR. I'm mentally a puddle of mush. However, it felt important to me to reply to some of the new discussion today. If something seems wack, I'd ask for the opportunity to clarify tomorrow after some sleep.

---

To start with: I care not one lick about the users of Nuclear or the convenience of having it, not having it, or having it and then removing it. This isn’t about success, or failure, or convenience.

I spent a few hours yesterday and today thinking through this on my own, with colleagues, community members, and members of other projects. Here are a few things that came out of it.

### Protecting Users

Early in the thread, lunarequest said that keeping it in the package set means allowing bigoted and hostile developers to be involved. To be clear: it does not. The author of this code, possessing those views, is not welcome to be part of this community. We are not “breaking bread” with them. We are not “putting up” with their behavior. If the Nuclear package breaks, nobody is required to fix it. 

I recognize that having their software packaged makes it possible to engage with their code, and could lead users of Nixpkgs to engage with the author.

#### Warning users

At another point, marcan suggests marking packages like this one with a warning to indicate that the project’s values conflict with Nixpkgs. You could imagine something like the browser plugin “shinigami-eyes” which identifies and warns about it.

This is effectively adding a database of bigots to Nixpkgs. I have several reasons that this should not be part of Nixpkgs, but probably the most important one: imagine the contribution flow of adding a project or author to the list. It would be a nightmare, and I don’t think the project would or could survive. Furthermore, as a fellow community member points out: an immutable log you can never get out of is punitive for people who change.

I'm reminded of the difficulty of applying technical solutions to a social problem.

Unfortunately, topics involving people are very difficult and sticky. Things are not always clear, and context is frequently missing or at least unevenly distributed.  

### Endorsement of the author

The project is specifically *not* endorsing the author’s bigotry.

Ultimately, decisions to include/exclude would mean implementing a subjective standard. It is a certainty that the subjective decisions don’t match essentially anyone’s position.

By choosing to remove some software, we are opting in to *automatically endorsing* all the remaining software in nixpkgs. There are a significant number of packages in the set that I cannot endorse.

### Comparing to other package sets

Most package sets in the world have a much stricter set of rules about what is included. Many of them are technical, or a bureaucratic process, or involve an in-person key signing with an existing maintainer.

A grim reality is, today, lots of important software from unpleasant people is packaged in other sets because their utility and importance is high. That software is “excusable” because we almost can’t imagine life without them. 

I believe the ease of contributing packages to Nixpkgs is one of its greatest strengths. However, it creates fertile ground to bring issues like this to the forefront by making the situation possible.

### Commenting is free

It is very easy for people who have very little history with the project to make grand statements and have it appear as though it is representative of the project. This is complicated by the ease by which someone can get a “Member” badge: anyone who maintains a package is a “member”, whether or not they can even merge a pull request or commit to the repository.

When I take a moderating action on GitHub or Matrix it is often because someone has raised a concern, pointing it out. Afterwards, I very often get several private messages saying thank you.

Unfortunately this means fewer people share their concerns publicly, and the project appears to have a weaker “immune response” than it does.

### The NixOS community is *pretty good*, and could do better

To start with: we need to do better. We need to be clearer about the project’s values and live them consistently.

Threads like this one do happen from time to time.

And, as a project in general, we work hard to eliminate and moderate out bigotry and unwelcoming behavior. Moderation is really hard, and everybody’s standard is slightly different.

We’re not the best, we have plenty of room to do better, but I firmly believe that the foundation’s leadership is committed to the values.
