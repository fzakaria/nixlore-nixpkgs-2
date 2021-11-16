From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Tue, 16 Nov 2021 00:08:57 +0000
Message-ID: <145528.c969474592@nixpkgs.nixlore.dev>
In-Reply-To: <145528@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#issuecomment-969474592
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When this package is used, versus the copier installed via pipx, a similar (but not identical) prompt appears, and seems to accept a value, however you will find that only the raw file is copied over, with no substitutions done. So in cop-test there will be a file named '[[ filename ]].txt.tmpl' with the contents "Hi, I'm [[ filename ]]".

This seems to be intended behavior https://github.com/copier-org/copier/blob/master/CHANGELOG.md#changed 
> We use Jinja 2 defaults now. {{ }} instead of [[ ]] and similar.

One thing to note is that I'm packaging off their master since it's more coherent with the rest of python packages. Breaking changes won't be reflected.
