From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: remove pcre as a native build input
Date: Fri, 26 May 2023 12:05:29 +0000
Message-ID: <233830.c1564291079@nixpkgs.nixlore.dev>
In-Reply-To: <233830@nixpkgs.nixlore.dev>
References: <233830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233830#issuecomment-1564291079
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because pcre-config was called in the configure script rather than in a makefile, I was able to pass an extra parameter to the configure script.
