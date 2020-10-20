From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Tue, 20 Oct 2020 20:11:00 +0000
Message-ID: <101096.c713110744@nixpkgs.nixlore.dev>
In-Reply-To: <101096@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713110744
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that:

> This is useful if you want to easily iterate or concatStringsSep the list offiles all found within a directory. (i.e. when constructing Java's CLASSPATH)

sounds likely to create accidental import from derivation.
