From: "frenck" <frenck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Mon, 14 Jun 2021 17:56:17 +0000
Message-ID: <126319.c860877888@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#issuecomment-860877888
X-GitHub-Login: frenck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what (nixpkgs) people are objecting, is that this package along with ambee, have been made a core dependency in home-assistant. So it's no longer an option for us to keep home-assistant up-to-date without shipping and updating your packages along with it. 

Unfortunately, your reasoning is untrue for a couple of reasons.

A) Home Assistant has the ability to automatically fetch dependencies. However, I understand that has been made impossible by this project as I understand. So, 🤷 
B) There are hundreds of Home Assistant dependencies you guys don't ship at this moment. An active example of this is PR #126047, which adds another package of mine, which has been a dependency for 1,5 years already. Yet, you have been able to ship without.

But I don't have to tell you guys that, because if you open the Home Assistant package in this repository, it has been nicely commented in the meta file for each of the integrations listed.

Considering I'm locked out of other communications in this GitHub org, because all threads are locked as "too heated" (which personally, I'm not heated... My request remain simple), yet community members of this org (include board members of this org) have been raiding the Home Assistant forums (my own home / I'm a maintainer of FYI) and other resources to public shame me. This has been highly disrespectful and the relationship with this project is IMHO not restorable. And I hope you can understand I don't want my name to be associated with this project for that reason.

Considering the actions taken by members of this project, I would find it more than fitting and respectable to honor my request to remove my packages from your indexes.

Thank you for your consideration.

With kind regards,

Franck Nijhof
