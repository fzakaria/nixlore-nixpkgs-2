From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Tue, 01 Nov 2022 19:16:46 +0000
Message-ID: <175586.c1298995692@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1298995692
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry the markers were added to facilitate a smooth transition, taking into account 3rd party repos. The "extra processing" is very minimal, because conversion happens at build time, not eval time. The markers will be removed in due time.
