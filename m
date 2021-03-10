From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80: fix on darwin
Date: Wed, 10 Mar 2021 15:20:45 +0000
Message-ID: <115487.c795593857@nixpkgs.nixlore.dev>
In-Reply-To: <115487@nixpkgs.nixlore.dev>
References: <115487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115487#issuecomment-795593857
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Double checked, and looks like the curl ext already has `doCheck = false`, so is unaffected. I think we're good now. 🙂

The wget thing looks unrelated to this PR. It fails similarly on `master` for me locally. Looks like #115698 is the culprit.
