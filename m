From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Mon, 26 Apr 2021 17:11:51 +0000
Message-ID: <118661.c827006415@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-827006415
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 said https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816764675
> Also I'd like to suggest to reflect our way of reviewing things:
> 
> We currently have 2.4k open PRs. I agree that it makes sense to audit changes, to check for potential breakage or bugs etc. But I don't think it helps (for newcomers and for keeping the queue under control) to leave nit-picky comments such as suggesting to write `callPackage foo/bar { }` rather than `callPackage foo/bar {}` or suggesting changes that are not related to the patch itself, but apply to (usually small) issues that happen to be in the same file.
> 
> Most of this can be automated by a tool and shouldn't require human effort. I personally think that focusing on things in changes that actually matter (well - from my PoV at least, feel free to disagree!) would make reviews more efficient and easier to justify (in contrast to "unreviewed" changes).

Is there an existing PR/issue regarding adding some sort of linting system to the CI to help avoid nitpicky manual reviews? The home manager project has standardized on using `nixfmt` for example.
