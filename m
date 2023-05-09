From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Tue, 09 May 2023 18:24:31 +0000
Message-ID: <230061.c1540666946@nixpkgs.nixlore.dev>
In-Reply-To: <230061@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#issuecomment-1540666946
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you please add us as maintainers to the package @kranurag7 along with @AlexsJones?

Sure, I will update the PR. 

> @AlexsJones can you please provide your details in the following form?

Invoking `gh api /users/AlexsJones` 
```bash
AlexsJones = {
  name = "Alex Jones";
  email = "alex@k8sgpt.ai";
  github = "AlexsJones";
  githubId = 1235925;
};
```
I will wait for Alex for the confirmation of email and other fields. 

> @developer-guy: @AlexsJones is still missing from [maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix)^

I will update the commits in this [order](https://github.com/NixOS/nixpkgs/pull/222164/commits) which means I will first add Alex as the maintainer in the first commit and then `k8sgpt init` in the subsequent commit.
