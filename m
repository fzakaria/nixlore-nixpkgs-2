From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Tue, 20 Jul 2021 18:50:09 +0000
Message-ID: <130699.c883616700@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-883616700
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>should I open another issue?

@Narice yes

>do these games work if you force them to run on an older version of proton?

@aanderse yes. **proton 5.0 and older works**

these proton versions don't work:

- experimental
- 6.3
- 5.13

these proton versions work:

- 5.0
- 4.11
- 4.2
- 3.16
- 3.7

(i actually tested with different proton versions, but only those that don't work)

>Are you familiar with how to force that?

yes, in the game properties

![Screenshot from 2021-07-20 20-04-20](https://user-images.githubusercontent.com/91113/126373522-5a5e2dfc-125b-4434-80d7-508ed32073fd.png)

>If you select Steam Linux Runtime - Soldier -> Betas -> previous_release, it works.

@baracoder yes. **that solves the issue** for now.
