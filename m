From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 10081 packages disapeared from packages.json
Date: Fri, 19 Feb 2021 10:40:05 +0000
Message-ID: <110348.c781992136@nixpkgs.nixlore.dev>
In-Reply-To: <110348@nixpkgs.nixlore.dev>
References: <110348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110348#issuecomment-781992136
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think such tools should show packages only once, even when they exist for different interpreters like emacs26 and emacs27. But it should be obvious that you can use both.

The raw package list should still contain all i guess, so tools like repology get all nixpkgs has to offer.

But that is a big topic and it's about UX.

For example in the search. Now it looks like this:
![Screenshot from 2021-02-19 11-28-56](https://user-images.githubusercontent.com/91113/108492658-b5312800-72a5-11eb-8848-5d68c026bbdd.png)

But this would be less cluttered and more user friendly:

![Screenshot from 2021-02-19 11-37-28](https://user-images.githubusercontent.com/91113/108493716-ed853600-72a6-11eb-8dab-0e498f8675ac.png)

(I opened an issue for that https://github.com/NixOS/nixos-search/issues/292)

Same in `nix search`.
