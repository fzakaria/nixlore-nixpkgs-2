From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disable builds globally for manually downloaded packages
Date: Tue, 20 Sep 2022 13:34:29 +0000
Message-ID: <191983.c1252363300@nixpkgs.nixlore.dev>
In-Reply-To: <191983@nixpkgs.nixlore.dev>
References: <191983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191983#issuecomment-1252363300
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It still errors in nixpkgs-review.
> 
> Ideally this should be fixed there but I am not sure how to generally fix it. You could skip single packages though.

@PedroHLC suggested a general solution at requireFile. And it seems to work fine.
