From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter vendorHashes are nondeterministic
Date: Wed, 12 Apr 2023 07:27:31 +0000
Message-ID: <211606.c1504796639@nixpkgs.nixlore.dev>
In-Reply-To: <211606@nixpkgs.nixlore.dev>
References: <211606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211606#issuecomment-1504796639
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a good first plan would be to throw an error if there are git dependencies, forcing maintainers to fetchgit themselves and patch pubspec.yaml for a path-based dep
