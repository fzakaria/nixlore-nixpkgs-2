From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Thu, 04 Feb 2021 17:42:14 +0000
Message-ID: <98214.c773486820@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-773486820
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Then we could either look into a way to generate a list of these downstream/reverse dependent packages and build only those in the test, or we could build all packages in the test. The latter is simpler, but more wasteful, and also annoying if an unrelated package is already broken. So I'll try to do the former, if you think that's useful.
