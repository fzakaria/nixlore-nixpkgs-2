From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pantheon-tweaks
Date: Thu, 26 Aug 2021 17:10:47 +0000
Message-ID: <115222.c906590706@nixpkgs.nixlore.dev>
In-Reply-To: <115222@nixpkgs.nixlore.dev>
References: <115222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115222#issuecomment-906590706
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I am not sure as this is not an official part of Pantheon.

yes, that is a concern, but we can make that clear in the description

@danrabbit do you think it is acceptable to enable a third-party component (e.g. pantheon-tweaks) with an option like `services.pantheon.tweaks.enable = true;` if we clarify that it is third-party in the description, which is for example displayed at the [nixos option search](https://search.nixos.org/options?channel=unstable&show=services.pantheon.contractor.enable&from=0&size=50&sort=relevance&type=packages&query=pantheon) or in the documentation?
