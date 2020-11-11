From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JVM default library path includes system folders
Date: Wed, 11 Nov 2020 23:10:22 +0000
Message-ID: <103493.c725712300@nixpkgs.nixlore.dev>
In-Reply-To: <103493@nixpkgs.nixlore.dev>
References: <103493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103493#issuecomment-725712300
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I'm hoping (haven't tested) that with an empty _OVERRIDE_LIBPATH_ the DT_RUNPATH at least will be searched for.
Do you want to work on this change together ? I don't have a lot of experience yet with the JDK derivation (8.nix etc..)
