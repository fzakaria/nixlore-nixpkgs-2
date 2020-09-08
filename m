From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] .github/workflows/editorconfig.yml: remove
Date: Tue, 08 Sep 2020 20:39:26 +0000
Message-ID: <97428.c689123342@nixpkgs.nixlore.dev>
In-Reply-To: <97428@nixpkgs.nixlore.dev>
References: <97428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97428#issuecomment-689123342
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently master isn't compliant with this check and there is a list of exceptions that also currently aren't checked, unless we're going to backport the change every time one of these errors is fixed I think having this on the release branch will get annoying very quickly.

I'm hoping to get the majority of this work done over the next couple of months so this shouldn't be an issue for the next release.
