From: "samuelludwig" <samuelludwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Tue, 16 Nov 2021 12:50:21 +0000
Message-ID: <145528.c970240607@nixpkgs.nixlore.dev>
In-Reply-To: <145528@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#issuecomment-970240607
X-GitHub-Login: samuelludwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > When this package is used, versus the copier installed via pipx, a similar (but not identical) prompt appears, and seems to accept a value, however you will find that only the raw file is copied over, with no substitutions done. So in cop-test there will be a file named '[[ filename ]].txt.tmpl' with the contents "Hi, I'm [[ filename ]]".
> 
> This seems to be intended behavior https://github.com/copier-org/copier/blob/master/CHANGELOG.md#changed
> 
> > We use Jinja 2 defaults now. {{ }} instead of [[ ]] and similar.
> 
> One thing to note is that I'm packaging off their master since it's more coherent with the rest of python packages. Breaking changes won't be reflected.

oh no... that means i might have had it in an actual working state before... my apologies, thank you, I at least for sure didn't properly package any of the dependencies for nix as you did here

EDIT: After more testing, they changed the default template extension too from .tmpl to .jinja! I didn't even see that in the changelog!

I will name one of my children after you
