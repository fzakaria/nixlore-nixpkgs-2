From: "bd-g" <bd-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-emoji: promises inexistent black-and-white version
Date: Mon, 22 May 2023 12:11:10 +0000
Message-ID: <221181.c1557110496@nixpkgs.nixlore.dev>
In-Reply-To: <221181@nixpkgs.nixlore.dev>
References: <221181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221181#issuecomment-1557110496
X-GitHub-Login: bd-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is the black and white font hidden behind an API? Is it legal to expose the hidden URL including the hash in Nixpkgs? I doubt that. Where do we check this? Does the hidden URL change (i.e., is it created "on demand"?).
> 
> With respect to the code in the NUR, I have the following suggestions/questions:
> 
> * google -> Google (description)
> * Why do you define all variables in the `let` expression when you only inherit them or use them once?

Thanks for the feedback! Always willing the learn and adjust. 

Legally, I was mainly thinking of the font license. I’m not sure about the URL question to be honest. That’s one reason I kept it in the NUR, I’m fine taking responsibility for it, I don’t use google products so I’m fine with them coming at me. Let me know if I should think about that different in terms of exposing the nix community through the NUR. 

The hidden URL can change as things are updated, so I don’t have to manually do it. See update.sh, which is modeled after the same idea used in the ‘plausible’ package in nixpkgs. 


I’ll adjust the description. 


For me, it is more readable to have those variables at the top of the file. Additionally, it made the regex is “update.sh” a lot easier.
