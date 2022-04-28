From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Thu, 28 Apr 2022 01:27:42 +0000
Message-ID: <170283.c1111638625@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#issuecomment-1111638625
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate your response and the labor you've put into this all! Thank you for continuing to moderate on this difficult issue and I'd like to specifically note that nothing I say further here requires a rapid response.

Also, apologies if this is wordy, as I also tend toward the introverted end of the spectrum and am typically a little less cogent by this time of day.

-----

> ### Endorsement of the author
> The project is specifically not endorsing the author’s bigotry.
> 
> Ultimately, decisions to include/exclude would mean implementing a subjective standard. It is a certainty that the subjective decisions don’t match essentially anyone’s position.
> 
> By choosing to remove some software, we are opting in to automatically endorsing all the remaining software in nixpkgs. There are a significant number of packages in the set that I cannot endorse.

I fundamentally cannot agree that removing this package means endorsing all other packages in nixpkgs. There is a third option: A commitment to having discussions about packages with harmful authors when concerns are brought forward and taking action based on the results of said discussions.

It shouldn't be underplayed that this is a significant commitment, and I'm not going to pretend it's not. But as you say we need to be better, and FOSS communities in general are consistently behind the curve on this.

It's very easy to say the project isn't endorsing the author's bigotry, or even if it is, packaging it it nixpkgs isn't endorsing said bigotry, but at the end of the day those are just words. The author refuses to integrate with projects led by transgender people *because they are transgender*, is this not already the project reflecting the author's bigotry? Is use of the project, even exempting this case, not granting the author social capital to spew their hateful rhetoric, especially in open source communities where use of a piece of software often involves engaging with the author? Then in what way is nixpkgs not endorsing the use of a piece of software by *specifically enabling users to use it through official channels?*

> #### Warning users
> At another point, marcan suggests marking packages like this one with a warning to indicate that the project’s values conflict with Nixpkgs. You could imagine something like the browser plugin “shinigami-eyes” which identifies and warns about it.
> 
> This is effectively adding a database of bigots to Nixpkgs. I have several reasons that this should not be part of Nixpkgs, but probably the most important one: imagine the contribution flow of adding a project or author to the list. It would be a nightmare, and I don’t think the project would or could survive. Furthermore, as a fellow community member points out: an immutable log you can never get out of is punitive for people who change.
> 
> I'm reminded of the difficulty of applying technical solutions to a social problem.
> 
> Unfortunately, topics involving people are very difficult and sticky. Things are not always clear, and context is frequently missing or at least unevenly distributed

I think we both agree that it would be a messy and unideal solution to add a database of bigots to Nixpkgs, there's no contention on that, but we seem to disagree that this is the end of the discussion in any way. It's not something any functional programmer likes to admit given the field-wide obsession with elegant and correct solutions, but any experienced developer knows that there's a time to implement less than ideal solutions because a solution is required nonetheless.

Mind you, I'm not saying that a "database of bigots" is the right solution by far, I would (as I've argued) reach for simply removing packages on a case by case basis, but regardless of the final solution "a database of bigots in nixpkgs" being an unideal solution isn't the be-all-end-all.

People are difficult, which is another thing we agree on, but removing the package based on a discussion of the harmful behaviors of the author is not "solving a social problem with a technical solution", it's "solving a social problem with a social solution, which results in technical changes". There needs to be no commitment to being perfect, if the author improves as a person then the package can later be added back to Nixpkgs through the same ad-hoc methodology. All of these are a reflection of the issue-tracker centric methodology Nixpkgs uses for *all* user-contributed changes already.

No one is requiring that nixpkgs be perfect, simply that it *tries to be better*. People are a complicated problem, social solutions are often messy, *so aim for correctness in process rather than correctness in result*. If there is data that's missed in a discussion that results in a package being removed or not, then when that data shows up, reopen the discussion and amend the technical side based on new conclusions.

> I believe the ease of contributing packages to Nixpkgs is one of its greatest strengths. However, it creates fertile ground to bring issues like this to the forefront by making the situation possible.

If contributing packages to Nixpkgs is easy, then allow disputing their inclusion to be similarly easy. By keeping the solution ad-hoc you allow correctness in process while simultaneously allowing incorrect conclusions, with the ability to amend those decisions as new data is uncovered.
