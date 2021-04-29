From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] last-resort: init at 13.001
Date: Thu, 29 Apr 2021 14:24:16 +0000
Message-ID: <120729.rc623103153@nixpkgs.nixlore.dev>
In-Reply-To: <120729.rc621116027@nixpkgs.nixlore.dev>
References: <120729@nixpkgs.nixlore.dev> <120729.rc621116027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120729#discussion_r623103153
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10299,6 +10299,12 @@
>      githubId = 2212422;
>      name = "uwap";
>    };
> +  V = {

> I am kind of dismayed by people seriously telling other people that they “can’t have a name”.

Agreed but not sure if anyone actually said that. "Can you please use deviant?" is just a suggestion/question and due to https://github.com/deviant/nixpkgs/blob/0f01e4f1b959f49897f94c485e71069bd923cc19/maintainers/maintainer-list.nix#L27 that question makes IMO sense. But I can (more or less) understand all parties here and this is not me saying that `V` is bad or "wrong" but that, looking at this discussion, we might want to drop https://github.com/deviant/nixpkgs/blob/0f01e4f1b959f49897f94c485e71069bd923cc19/maintainers/maintainer-list.nix#L27 (not sure if this is also stated in other places) to avoid issues like this in the future.

**Edit:** Basically I only wanted to mention our lax "guideline" as a missing reference/datapoint and see if it might make sense to discuss that statement in (e.g.) a dedicated GH issue (there are certainly both advantages and disadvantages to that recommendation):
```
`handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
```

(but then again it might be irrelevant as this is just something that might've triggered this discussion but it doesn't seem to be the actual problem in this case, just the last straw)
