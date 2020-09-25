From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 25 Sep 2020 13:58:42 +0000
Message-ID: <98316.c698945001@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-698945001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed some TODOs in the project. As for SOF / UCM support (https://github.com/NixOS/nixpkgs/issues/98470) I only tested the build to work, but I don't know if it'd actually work for those laptops' users.

As for [this card](https://github.com/NixOS/nixpkgs/projects/30#card-45843193), the last commit I pushed (e3c6822bdd5e684f782e2f8f6961f74eb0007ed5) should do it, but we should set the libexecdir? (@worldofpeace )
