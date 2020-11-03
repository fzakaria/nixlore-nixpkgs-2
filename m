From: "EuAndreh" <EuAndreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 22:45:28 +0000
Message-ID: <102668.c721413393@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#issuecomment-721413393
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @jonringer.

I've addressed your comments and rebased. I've only responded to the
comment on `githubId`.

Jonathan Ringer <notifications@github.com> writes:

>> @@ -2733,6 +2733,10 @@
>        fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F";
>      }];
>    };
> +  euandreh = {
> +    name = "EuAndreh";
> +    email = "eu@euandre.org";
>
> please add github (name) and githubId
>

I didn't want to tie being a package maintainer with my GitHub profile.
The file says this is an optional step [0], so I chose to not add it.

[0]: https://github.com/nixos/nixpkgs/blob/6e0320ebc12711f1f648f25e6cc497e49beb5004/maintainers/maintainer-list.nix#L8-L10
