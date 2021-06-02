From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 02 Jun 2021 09:25:11 +0000
Message-ID: <124055.c852863588@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-852863588
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the doc issue? I don't know anything about xml vs markdown, I'm willing to go either way, do we want to address the issue in this PR?

AFAICS there isn't really much migrated, so it's not clear to me how I can do the fancy stuff such as referencing options in code-examples or callout-lists in markdown. Probably cheaper to run pandoc once anyways :shrug: 

> I'm not sure you need this patch. If you create the extension before hand, it won't try to create it again.


I *think* that this wasn't sufficient, but I have a new theory why. Gotta check if I can remove it :)
