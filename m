From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Wed, 09 Jun 2021 10:01:32 +0000
Message-ID: <98214.c857562267@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-857562267
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about all the changes to the documentation, as I believe that is aimed more at users, but I am happy with all the code changes

Yes, I understand. That's why this section is at the end, so mere users will stop reading at some point and not miss anything important. However my impression is that nixpkgs is a rabbit hole, and after some time of using, users automatically evolve into maintainers, and then it's great if they have some docs to get started. (I remember having a hard time starting to contribute to the Haskell ecosystem in nixpkgs, and I'd like to prevent that for future maintainers.) Also, sometimes Agda library authors might want to have their library included, so they can directly jump to that place.

Should I maybe add a sentence saying something to the effect of "If you just want to use Agda, you don't need to read this"?
