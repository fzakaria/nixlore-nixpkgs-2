From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosspay: init at unstable-2020-12-02
Date: Mon, 03 May 2021 09:38:10 +0000
Message-ID: <119750.c831144939@nixpkgs.nixlore.dev>
In-Reply-To: <119750@nixpkgs.nixlore.dev>
References: <119750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119750#issuecomment-831144939
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

* Still struggling with setting up database connection, because psycopg2 complains about empty password. Weird, by default postgres doesn't use `trust` as it is in docs - this sounds not right but I'm not sure.
* This module will not configure nginx. I set up gunicorn.
* I use connectionString because it is the format that sqlalchemy uses, and it's easier to left it as it is.
* TODO: cronjob.py
