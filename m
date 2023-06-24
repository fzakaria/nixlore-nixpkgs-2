From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: Use proper Gemfile and unbreak package
Date: Sat, 24 Jun 2023 05:42:58 +0000
Message-ID: <235668.c1605277067@nixpkgs.nixlore.dev>
In-Reply-To: <235668@nixpkgs.nixlore.dev>
References: <235668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235668#issuecomment-1605277067
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed this in #239518. I've used the Gemfile from redmine 5.0.5 and made sure that `rexml` gem is always included.
