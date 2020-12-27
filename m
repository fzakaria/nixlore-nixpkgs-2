From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix sha256 hash
Date: Sun, 27 Dec 2020 17:13:00 +0000
Message-ID: <107736.c751492725@nixpkgs.nixlore.dev>
In-Reply-To: <107736@nixpkgs.nixlore.dev>
References: <107736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107736#issuecomment-751492725
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait... I see my colleague actually tried to address this in https://github.com/NixOS/nixpkgs/pull/107511/files

I'm trying to understand the comment in there that says "The checksum you have provided will work on your computer, as the output checksum matches something that was already fetched".

I still get this error on newly provisioned machines when trying to build from source. I guess we somehow add a package that has the same name but a different hash somehow?
