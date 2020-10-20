From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Tue, 20 Oct 2020 23:27:49 +0000
Message-ID: <101096.c713196586@nixpkgs.nixlore.dev>
In-Reply-To: <101096@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713196586
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that:
> 
> > This is useful if you want to easily iterate or concatStringsSep the list offiles all found within a directory. (i.e. when constructing Java's CLASSPATH)
> 
> sounds likely to create accidental import from derivation.

Can you elaborate ? Is it because the returned lists are PATH and not string ?
