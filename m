From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: 26.0.2 -> 26.1.2
Date: Wed, 10 Feb 2021 13:29:07 +0000
Message-ID: <111029.c776706022@nixpkgs.nixlore.dev>
In-Reply-To: <111029@nixpkgs.nixlore.dev>
References: <111029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111029#issuecomment-776706022
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lambdadog Did you check that the browser plugin still works? I see that you removed the use of `refs/tags/${version}` as the rev, but I think that has the unfortunate effect of not pulling submodules, which in turn means that the browser plugin does not work.
