From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] toShell*: turn nix data-structures into its shell equivalents
Date: Sat, 27 Nov 2021 18:27:27 +0000
Message-ID: <147551.c980781274@nixpkgs.nixlore.dev>
In-Reply-To: <147551@nixpkgs.nixlore.dev>
References: <147551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147551#issuecomment-980781274
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't structuredAttrs supposed this problem, well, structurally? (Excuse the bad pun)
> Perhaps that could be a simpler solution to your original problem?

@roberth I don't think `structuredAttrs` is a solution, because it does not exist right now

- [nix stable](https://nixos.org/manual/nix/stable/?search=structuredAttrs)
  
  ![image](https://user-images.githubusercontent.com/47480384/143691796-dd0c91d0-e1ce-42bc-b874-9717ca99feb3.png)
- [nix unstable](https://nixos.org/manual/nix/unstable/?search=structuredAttrs)

  ![image](https://user-images.githubusercontent.com/47480384/143691812-fb4fda7c-5dd5-4af8-9711-6ca2f6c66eb8.png)
- [nixpkgs unstable](https://nixos.org/manual/nixpkgs/unstable/)

  ![image](https://user-images.githubusercontent.com/47480384/143691959-e85e6d12-74de-43b3-91c8-c7eb196dc530.png)
- Still a draft after 2 years: https://github.com/NixOS/nixpkgs/pull/72074
 
On the other hand, this PR gets the job done, today, with docs:

![image](https://user-images.githubusercontent.com/47480384/143708687-42211cbb-df8b-4681-8892-05785bec6680.png)
