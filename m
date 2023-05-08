From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki-js fails to start with Postgresql
Date: Mon, 08 May 2023 09:59:57 +0000
Message-ID: <229722.c1538100703@nixpkgs.nixlore.dev>
In-Reply-To: <229722@nixpkgs.nixlore.dev>
References: <229722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229722#issuecomment-1538100703
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpashton the username for the database is supposed to be `wiki-js` (note the dash). That's because we do socket authentication by default against postgresql and the user of `wiki-js.service` is also called `wiki-js` (because of the `DynamicUser` setting). So I'm pretty sure that this is not a bug and can be closed.
