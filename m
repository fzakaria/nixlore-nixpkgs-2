From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions needed for in Nixpkgs
Date: Sun, 22 Nov 2020 19:28:02 +0000
Message-ID: <104594.c731828681@nixpkgs.nixlore.dev>
In-Reply-To: <104594@nixpkgs.nixlore.dev>
References: <104594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104594#issuecomment-731828681
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel I should note, before more GitHub Actions start being added, that, at least to my understanding, Actions configured with the default `GITHUB_TOKEN`, as seems common (e.g., all the Actions linked above say to use this token), have the equivalent of full push access (see, e.g., [(1)](https://docs.github.com/en/free-pro-team@latest/actions/reference/authentication-in-a-workflow#permissions-for-the-github_token), [(2)](https://docs.github.com/en/free-pro-team@latest/rest/reference/permissions-required-for-github-apps#permission-on-contents), [(3)](https://docs.github.com/en/free-pro-team@latest/rest/reference/git#update-a-reference)), which most or all of these tasks shouldn't need. Per (1), one should be able to use a custom, more restricted token instead.
