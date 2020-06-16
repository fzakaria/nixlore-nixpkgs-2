From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix running rmlint --gui
Date: Tue, 16 Jun 2020 12:19:14 +0000
Message-ID: <90267.c644727114@nixpkgs.nixlore.dev>
In-Reply-To: <90267@nixpkgs.nixlore.dev>
References: <90267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90267#issuecomment-644727114
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that sounds right. If you want to prevent double wrapping, you can also go the other way round with `gappsWrapperArgs+=(--prefix PYTHONPATH : …)`.

I would still prefer working with upstream to decouple the GUI into a separate executable and possibly package, though.
