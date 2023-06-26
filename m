From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Mon, 26 Jun 2023 08:59:31 +0000
Message-ID: <239713.c1607020101@nixpkgs.nixlore.dev>
In-Reply-To: <239713@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#issuecomment-1607020101
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your two commits "lemmy: Support secret options" and "lemmy: use LoadCredential=" should be squashed into one and commit messages need to be updated:

> To allow for fine grained permissions on secret
files the `lemmy` service is being run under the
`lemmy` system user.

> This allows the service to run under a dynamic user.
