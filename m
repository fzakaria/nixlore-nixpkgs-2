From: "alex-giusi-tiri" <alex-giusi-tiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM Background Cannot Be Set to a Colour
Date: Sat, 05 Mar 2022 21:40:55 +0000
Message-ID: <106109.c1059835228@nixpkgs.nixlore.dev>
In-Reply-To: <106109@nixpkgs.nixlore.dev>
References: <106109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106109#issuecomment-1059835228
X-GitHub-Login: alex-giusi-tiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing it!
I think that the letters [A-Fa-f] are missing, though.
I investigated a little further, and I found that all of these work as expected, too; upper- and lower-case letters in the #RGB format, but also color names, for example:
`"blue"` `"green"` `"yElLoW"` `"#AbCdEf"`.
I would say that it would be simpler to have a string type, which would allow all of what upstream would allow as value themselves, withouth much need for keeping the nix definition up-to-date with upstream (not necessarily that it would change often), without the need to explicitly list the all values themselves. Or, maybe it is achievable (with a rule set (strMatching)?); I'm not sure.
What do you think?
Thanks!
